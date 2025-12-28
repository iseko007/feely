const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

// ---------- Timezone helpers (no external deps) ----------
const SOFIA_ZONE = "Europe/Sofia";

/**
 * Format a JS Date into parts for the Sofia timezone using Intl.
 * Returns an object: { year, month, day, hour, minute, second } (numbers)
 */
function sofiaParts(d) {
  const fmt = new Intl.DateTimeFormat("en-GB", {
    timeZone: SOFIA_ZONE,
    year: "numeric",
    month: "numeric",
    day: "numeric",
    hour: "2-digit",
    minute: "2-digit",
    second: "2-digit",
    hour12: false,
  });
  const parts = fmt.formatToParts(d);
  const out = {};
  for (const p of parts) {
    if (p.type === "year") out.year = Number(p.value);
    if (p.type === "month") out.month = Number(p.value);
    if (p.type === "day") out.day = Number(p.value);
    if (p.type === "hour") out.hour = Number(p.value);
    if (p.type === "minute") out.minute = Number(p.value);
    if (p.type === "second") out.second = Number(p.value);
  }
  return out;
}

/**
 * Find the exact UTC Date that corresponds to Sofia local midnight for a given Sofia Y/M/D.
 * We search in a ±36 hour window in 15-minute steps — cheap and robust across DST transitions.
 * Returns a JS Date (UTC instant) for Sofia midnight (00:00:00 local).
 */
function findSofiaMidnightUTC(year, month0based, day) {
  // pivot: UTC milliseconds for the numeric Y/M/D at 00:00 (not the correct instant, but central)
  const pivotUtc = Date.UTC(year, month0based, day, 0, 0, 0);
  const windowMs = 36 * 60 * 60 * 1000; // 36 hours each direction
  const stepMs = 15 * 60 * 1000; // 15 minutes

  const start = pivotUtc - windowMs;
  const end = pivotUtc + windowMs;

  for (let t = start; t <= end; t += stepMs) {
    const parts = sofiaParts(new Date(t));
    if (
      parts.year === year &&
      parts.month === month0based + 1 &&
      parts.day === day &&
      parts.hour === 0 &&
      parts.minute === 0 &&
      parts.second === 0
    ) {
      return new Date(t);
    }
  }
  // Fallback: return pivotUtc (rare)
  return new Date(pivotUtc);
}

/**
 * Compute Sofia-local boundaries for "today" (midnight Sofia) and "tomorrow" (the next midnight).
 * Returns { startTodayUtcDate, startTomorrowUtcDate, dateKey }.
 * dateKey is "YYYY-MM-DD" for the Sofia local date.
 */
function computeSofiaTodayWindow() {
  const now = new Date();
  const p = sofiaParts(now);
  const year = p.year,
    month0 = p.month - 1,
    day = p.day;

  const startTodayUtcDate = findSofiaMidnightUTC(year, month0, day);
  const startTomorrowUtcDate = new Date(
    startTodayUtcDate.getTime() + 24 * 60 * 60 * 1000,
  );

  // Build dateKey (YYYY-MM-DD) from Sofia parts (zero-padded)
  const y = String(year);
  const m = String(p.month).padStart(2, "0");
  const d = String(p.day).padStart(2, "0");
  const dateKey = `${y}-${m}-${d}`;

  return { startTodayUtcDate, startTomorrowUtcDate, dateKey };
}

// ---------- Function (only timezone handling changed) ----------
exports.moodInstabilityAlert = functions.firestore
  .document("childReports/{reportId}")
  .onCreate(async (snap, context) => {
    const data = snap.data();
    if (!data || data.type !== "mood") return null;

    const db = admin.firestore();
    const messaging = admin.messaging();
    const childRef = data.childRef;
    if (!childRef) {
      console.log("No childRef on created report — aborting.");
      return null;
    }

    // ─── today’s Sofia window (DST-aware) ─────────────────────
    const { startTodayUtcDate, startTomorrowUtcDate, dateKey } =
      computeSofiaTodayWindow();

    const startToday = startTodayUtcDate; // JS Date (UTC instant of Sofia midnight)
    const startTomorrow = startTomorrowUtcDate;
    const todayTs = admin.firestore.Timestamp.fromDate(startToday);
    const tomorrowTs = admin.firestore.Timestamp.fromDate(startTomorrow);

    // ─── get the last two mood reports for this child today ───
    let lastTwoSnap;
    try {
      lastTwoSnap = await db
        .collection("childReports")
        .where("childRef", "==", childRef)
        .where("type", "==", "mood")
        .where("dateCreated", ">=", todayTs)
        .where("dateCreated", "<", tomorrowTs)
        .orderBy("dateCreated", "desc")
        .limit(2)
        .get();
    } catch (e) {
      console.error("Query failed (maybe missing composite index):", e);
      return null;
    }

    if (lastTwoSnap.size < 2) {
      // Not enough reports yet for an instant check
      return null;
    }

    const [latestDoc, prevDoc] = lastTwoSnap.docs;
    const latestScore = Number(latestDoc.data().moodScore);
    const prevScore = Number(prevDoc.data().moodScore);
    if (!Number.isFinite(latestScore) || !Number.isFinite(prevScore)) {
      console.log("Non-numeric moodScore(s); aborting.");
      return null;
    }

    const diff = Math.abs(latestScore - prevScore);
    const THRESH = 4;
    if (diff < THRESH) {
      console.log(`Score diff ${diff} < ${THRESH}; no alert.`);
      return null;
    }

    // ─── build message with positive / negative wording ─────────
    const moodMap = {
      1: "Много тъжно",
      2: "Тъжно",
      3: "Малко тъжно",
      4: "Нормално",
      5: "Щастливо",
      6: "Много щастливо",
      7: "Отлично",
    };
    const prevMood = moodMap[prevScore] || String(prevScore);
    const latestMood = moodMap[latestScore] || String(latestScore);
    const isPositive = latestScore > prevScore;

    // child nickname (same as original)
    const childSnap = await childRef.get();
    const nickname =
      (childSnap.data() || {}).child_ParentNickname || "Вашето дете";

    let title, description;
    if (isPositive) {
      title = `Настроението на ${nickname} се подобри`;
      description = `${nickname} се почувства много по-добре - от '${prevMood}' до '${latestMood}'.`;
    } else {
      title = `Настроението на ${nickname} се влоши`;
      description = `${nickname} се почувства по-зле - от '${prevMood}' до '${latestMood}'.`;
    }

    // ─── notify each parent (respect toggles) ────────────────────
    const parentsSnap = await db
      .collection("users")
      .where("parent_Children", "array-contains", childRef)
      .get();

    for (const pd of parentsSnap.docs) {
      const parentRef = pd.ref;
      const parentData = pd.data() || {};

      // respect same toggles you had
      if (
        parentData.parent_ParentAlertsBool !== true ||
        parentData.parent_LowMoodAlertsBool !== true
      ) {
        console.log(`↳ parent ${parentRef.id} has alerts disabled, skipping`);
        continue;
      }

      const tokenSnap = await parentRef.collection("fcm_tokens").get();
      const tokens = tokenSnap.docs
        .map((d) => d.data().fcm_token)
        .filter((t) => typeof t === "string");

      if (!tokens.length) {
        console.log(
          `↳ parent ${parentRef.id} has no FCM tokens — will still write internal notification`,
        );
      } else {
        // send push one-by-one (keeps original behavior)
        for (const token of tokens) {
          try {
            await messaging.send({
              token,
              notification: { title, body: description },
            });
          } catch (e) {
            console.warn(`FCM send failed for ${parentRef.id}:`, e);
          }
        }
      }

      // internal notification (kept as original; always written)
      await db.collection("internalNotifications").add({
        title,
        description,
        user: parentRef,
        childRef,
        dateCreated: admin.firestore.Timestamp.now(),
        seen: false,
        type: "alert",
      });

      console.log(
        `✔ instant alert recorded/sent for ${parentRef.id} for child ${childRef.id}`,
      );
    }

    // No guard writes/reads here — we don't create extra collections.

    return null;
  });
