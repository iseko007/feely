const functions = require("firebase-functions");
const admin = require("firebase-admin");
// FlutterFlow auto-initializes admin; don't call initializeApp().
const db = admin.firestore();

/* ----------------------- Timezone helpers (DST-aware) ---------------------- */

/** Return the zone offset in milliseconds for the given UTC instant and IANA tz. */
function getZoneOffsetMs(date, tz) {
  // Prefer 'shortOffset' (e.g., "GMT+2")
  try {
    const fmt = new Intl.DateTimeFormat("en", {
      timeZone: tz,
      timeZoneName: "shortOffset",
      hour: "2-digit",
      minute: "2-digit",
    });
    const parts = fmt.formatToParts(date);
    const tzPart = parts.find((p) => p.type === "timeZoneName");
    if (tzPart && /GMT([+-])(\d{1,2})(?::(\d{2}))?/.test(tzPart.value)) {
      const m = tzPart.value.match(/GMT([+-])(\d{1,2})(?::(\d{2}))?/);
      const sign = m[1] === "+" ? 1 : -1;
      const hours = parseInt(m[2] || "0", 10);
      const minutes = parseInt(m[3] || "0", 10);
      return sign * (hours * 60 + minutes) * 60 * 1000;
    }
  } catch (_) {}

  // Fallback: parse "EET"/"EEST"
  try {
    const alt = new Intl.DateTimeFormat("en", {
      timeZone: tz,
      timeZoneName: "short",
    })
      .formatToParts(date)
      .find((p) => p.type === "timeZoneName");
    if (alt) {
      if (/EEST/i.test(alt.value)) return 3 * 60 * 60 * 1000;
      if (/EET/i.test(alt.value)) return 2 * 60 * 60 * 1000;
    }
  } catch (_) {}

  // Worst case: assume UTC
  return 0;
}

/**
 * Convert local (Europe/Sofia) Y/M/D @ 00:00 to its UTC instant (ms).
 * Does a second pass to handle DST transitions cleanly.
 */
function localMidnightToUtcMs(y, mZeroBased, d, tz) {
  const base = Date.UTC(y, mZeroBased, d, 0, 0, 0, 0);
  let offset = getZoneOffsetMs(new Date(base), tz);
  let utcMs = base - offset;

  // Re-evaluate offset at the guessed UTC instant (handles DST switch days).
  const offset2 = getZoneOffsetMs(new Date(utcMs), tz);
  if (offset2 !== offset) {
    utcMs = base - offset2;
  }
  return utcMs;
}

/** Compute daily/weekly/monthly anchors for a given report time (ms). */
function anchorsFromMillisEuropeSofia(ms) {
  const TZ = "Europe/Sofia";

  // Get the local date components for THIS instant
  const offsetNow = getZoneOffsetMs(new Date(ms), TZ);
  const local = new Date(ms + offsetNow);
  const y = local.getUTCFullYear();
  const m = local.getUTCMonth(); // 0..11
  const d = local.getUTCDate();

  // Daily start (local midnight)
  const dayStartUtcMs = localMidnightToUtcMs(y, m, d, TZ);

  // Monday-based week start: compute Monday's local date, then convert
  const jsDay = local.getUTCDay(); // 0=Sun..6=Sat (in "local" timeline)
  const daysFromMon = (jsDay + 6) % 7; // Mon->0
  const monLocal = new Date(Date.UTC(y, m, d - daysFromMon, 0, 0, 0, 0));
  const monY = monLocal.getUTCFullYear();
  const monM = monLocal.getUTCMonth();
  const monD = monLocal.getUTCDate();
  const weekStartUtcMs = localMidnightToUtcMs(monY, monM, monD, TZ);

  // Next Monday local midnight → week end is previous millisecond
  const nextMonLocal = new Date(Date.UTC(monY, monM, monD + 7, 0, 0, 0, 0));
  const nextMonUtcMs = localMidnightToUtcMs(
    nextMonLocal.getUTCFullYear(),
    nextMonLocal.getUTCMonth(),
    nextMonLocal.getUTCDate(),
    TZ,
  );
  const weekEndUtcMs = nextMonUtcMs - 1;

  // Month start (1st @ 00:00 local)
  const monthStartUtcMs = localMidnightToUtcMs(y, m, 1, TZ);

  const toTs = (utcMs) => admin.firestore.Timestamp.fromMillis(utcMs);
  return {
    day: toTs(dayStartUtcMs),
    weekStart: toTs(weekStartUtcMs),
    weekEnd: toTs(weekEndUtcMs),
    monthStart: toTs(monthStartUtcMs),
  };
}

/* --------------------------- Aggregation primitives ------------------------ */

async function upsertRunningAverageByQuery({
  colRef,
  where,
  baseCreate,
  score,
}) {
  let q = colRef;
  for (const [field, op, value] of where) q = q.where(field, op, value);

  const snap = await q.limit(1).get();

  if (snap.empty) {
    await colRef.add({
      ...baseCreate,
      average: score,
      count: 1,
    });
    return { created: true, average: score, count: 1 };
  }

  const docRef = snap.docs[0].ref;
  return db.runTransaction(async (trx) => {
    const fresh = await trx.get(docRef);
    const data = fresh.data() || {};
    const oldAvg = Number(data.average) || 0;
    const oldCnt = Number(data.count) || 0;
    const newCnt = oldCnt + 1;
    const newAvg = (oldAvg * oldCnt + score) / newCnt;
    trx.update(docRef, { average: newAvg, count: newCnt });
    return { created: false, average: newAvg, count: newCnt };
  });
}

/** Extract uid from a DocumentReference or string like "users/{uid}". */
function uidFromChildRef(childRef) {
  // Firestore DocumentReference has .path
  if (childRef && typeof childRef.path === "string") {
    const parts = childRef.path.split("/");
    if (parts[0] === "users" && parts[1]) return parts[1];
  }
  // Sometimes serialized as string
  if (typeof childRef === "string") {
    const m = childRef.match(/^users\/([^/]+)$/);
    if (m) return m[1];
  }
  return null;
}

/* --------------------------------- Trigger -------------------------------- */

exports.onChildReportCreate = functions.firestore
  .document("childReports/{reportId}")
  .onCreate(async (snap) => {
    const data = snap.data() || {};

    // Only aggregate for type circle/day (skip mood)
    const type = data.type;
    if (type === "mood") return null;

    const score = Number(data.moodScore);
    if (!Number.isFinite(score) || score < 1 || score > 7) {
      console.warn("Invalid score; skipping:", score);
      return null;
    }

    const uid = uidFromChildRef(data.childRef);
    if (!uid) {
      console.error(
        "Missing or unparsable childRef; expected users/{uid}.",
        data.childRef,
      );
      return null;
    }

    const subtype = data.subtype === undefined ? null : data.subtype;

    // Prefer explicit dateCreated; otherwise use Firestore's createTime
    const tsMillis =
      data.dateCreated && typeof data.dateCreated.toMillis === "function"
        ? data.dateCreated.toMillis()
        : snap.createTime.toMillis();

    const { day, weekStart, weekEnd, monthStart } =
      anchorsFromMillisEuropeSofia(tsMillis);
    const userDoc = db.collection("users").doc(uid);

    // DAILY
    await upsertRunningAverageByQuery({
      colRef: userDoc.collection("daily_summary"),
      where: [
        ["type", "==", type],
        ["subtype", "==", subtype],
        ["date", "==", day],
      ],
      baseCreate: { type, subtype, date: day },
      score,
    });

    // WEEKLY (Mon 00:00 → Sun 23:59:59.999 local)
    await upsertRunningAverageByQuery({
      colRef: userDoc.collection("weekly_summary"),
      where: [
        ["type", "==", type],
        ["subtype", "==", subtype],
        ["startDate", "==", weekStart],
        ["endDate", "==", weekEnd],
      ],
      baseCreate: { type, subtype, startDate: weekStart, endDate: weekEnd },
      score,
    });

    // MONTHLY (1st 00:00 local)
    await upsertRunningAverageByQuery({
      colRef: userDoc.collection("monthly_summary"),
      where: [
        ["type", "==", type],
        ["subtype", "==", subtype],
        ["monthStart", "==", monthStart],
      ],
      baseCreate: { type, subtype, monthStart },
      score,
    });

    return null;
  });
