const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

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
  // anchor - naive UTC for same numeric YMD at 00:00 (this is not the correct instant but a pivot)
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
  // Fallback: approximate by taking pivotUtc and subtracting current offset
  // (shouldn't normally reach here)
  const nowParts = sofiaParts(new Date());
  const approxOffsetMs =
    (nowParts.hour - new Date().getUTCHours()) * 60 * 60 * 1000;
  return new Date(pivotUtc - approxOffsetMs);
}

/**
 * Return a JS Date (UTC instant) representing "now" in Sofia (i.e., the current absolute instant).
 * That's simply new Date() — left for clarity.
 */
function sofiaNow() {
  return new Date();
}

/**
 * Build a Date (UTC instant) for Sofia's local start-of-day (midnight) for today and yesterday.
 * Returns { todayUtcDate, yesterdayUtcDate } where each is a JS Date object representing the UTC instant.
 */
function computeSofiaDayBoundaries() {
  const now = new Date();
  const p = sofiaParts(now);
  const year = p.year,
    month0 = p.month - 1,
    day = p.day;

  const todayUtcDate = findSofiaMidnightUTC(year, month0, day);
  // compute yesterday by finding midnight for the Sofia date one day earlier
  // To safely get the previous local day we can subtract 24h from the found midnight and read its Sofia parts
  const yesterdayCandidate = new Date(
    todayUtcDate.getTime() - 24 * 60 * 60 * 1000,
  );
  const yParts = sofiaParts(yesterdayCandidate);
  const yesterdayUtcDate = findSofiaMidnightUTC(
    yParts.year,
    yParts.month - 1,
    yParts.day,
  );

  return { todayUtcDate, yesterdayUtcDate };
}

exports.missedMoodCheckin =
  functions// Fire at 19:20 UTC daily (that’s 22:20 UTC+3)
  .pubsub
    .schedule("0 5 * * *")
    .timeZone("UTC")
    .onRun(async () => {
      const db = admin.firestore();
      const messaging = admin.messaging();

      // ─── compute today/yesterday boundaries in UTC, based on LOCAL midnight (Europe/Sofia) ───
      const {
        todayUtcDate: startOfTodayUtc3Utc,
        yesterdayUtcDate: startOfYesterdayUtc3Utc,
      } = computeSofiaDayBoundaries();

      const todayTs = admin.firestore.Timestamp.fromDate(startOfTodayUtc3Utc);
      const yesterdayTs = admin.firestore.Timestamp.fromDate(
        startOfYesterdayUtc3Utc,
      );

      // ─── 1) fetch all parents ───────────────────────────────────────────────────────────
      const parentsSnap = await db
        .collection("users")
        .where("type", "==", "parent")
        .get();

      for (const parentDoc of parentsSnap.docs) {
        const parentRef = parentDoc.ref;
        const pd = parentDoc.data();

        // ─── respect parent toggles: need both main and inactivity alerts enabled ─────────
        if (
          pd.parent_ParentAlertsBool !== true ||
          pd.parent_InactivityAlertsBool !== true
        ) {
          console.log(`↳ parent ${parentRef.id} has alerts disabled, skipping`);
          continue;
        }

        const children = Array.isArray(pd.parent_Children)
          ? pd.parent_Children
          : [];

        // ─── 2) load FCM tokens (kept at parent level so we can use for each child) ───────
        const tokensSnap = await parentRef.collection("fcm_tokens").get();
        const tokens = tokensSnap.docs
          .map((d) => d.data().fcm_token)
          .filter((t) => typeof t === "string");

        // --- CHANGED: do NOT 'continue' when tokens are empty.
        // We still want to process children and create internalNotifications even if no push tokens exist.
        if (tokens.length === 0) {
          console.log(
            `↳ no tokens for ${parentRef.id}, will still create internal notifications`,
          );
          // don't continue
        }

        // ─── 3) process each child ───────────────────────────────────────────────────────
        for (const childRef of children) {
          try {
            // a) get most recent mood report
            const lastRepSnap = await db
              .collection("childReports")
              .where("childRef", "==", childRef)
              .where("type", "==", "mood")
              .orderBy("dateCreated", "desc")
              .limit(1)
              .get();

            // if *no* reports ever, skip
            if (lastRepSnap.empty) {
              console.log(
                `↳ no mood reports for child ${childRef.id}, skipping`,
              );
              continue;
            }

            const lastDate = lastRepSnap.docs[0].data().dateCreated.toDate();

            // b) skip if they’ve already reported *today*
            if (lastDate.getTime() >= startOfTodayUtc3Utc.getTime()) {
              continue;
            }

            // fetch child's profile
            const childDoc = await childRef.get();
            const cd = childDoc.data() || {};
            const nickname = cd.child_ParentNickname || "Вашето дете";

            // determine verb based on sex, with fallback
            const sex = cd.child_Sex;
            const verb =
              sex === "boy"
                ? "гласувал"
                : sex === "girl"
                  ? "гласувала"
                  : "гласувал/а";

            const title = "Пропуснато гласуване";
            let body;

            // c) if lastDate was *yesterday*:
            if (lastDate.getTime() >= startOfYesterdayUtc3Utc.getTime()) {
              // count yesterday’s votes
              const countSnap = await db
                .collection("childReports")
                .where("childRef", "==", childRef)
                .where("type", "==", "mood")
                .where("dateCreated", ">=", yesterdayTs)
                .where("dateCreated", "<", todayTs)
                .get();

              const count = countSnap.size;
              if (count >= 3) {
                continue; // they hit their quota
              }
              body = `${nickname} ${verb} ${count}/3 пъти вчера`;

              // d) else (last vote >1 day ago):
            } else {
              // compute days since last vote (normalized to whole days) using Sofia local dates
              // get Sofia local midnight for lastDate's local day and compare
              const lastParts = sofiaParts(lastDate);
              const lastLocalMidnightUtc = findSofiaMidnightUTC(
                lastParts.year,
                lastParts.month - 1,
                lastParts.day,
              );

              const msPerDay = 24 * 60 * 60 * 1000;
              const daysAway = Math.round(
                (startOfTodayUtc3Utc.getTime() -
                  lastLocalMidnightUtc.getTime()) /
                  msPerDay,
              );

              body = `${nickname} не е ${verb} от ${daysAway} дни`;
            }

            // ─── 4) send FCM one-by-one (only if tokens exist) ─────────────────────────────
            if (tokens.length > 0) {
              for (const token of tokens) {
                await messaging.send({
                  token,
                  notification: { title, body },
                });
              }
            } else {
              console.log(
                `↳ parent ${parentRef.id} has no tokens — skipping push send for child ${childRef.id}`,
              );
            }

            // ─── 5) record an internal notification (always) ──────────────────────────────
            await db.collection("internalNotifications").add({
              title,
              description: body,
              user: parentRef,
              dateCreated: admin.firestore.Timestamp.now(),
              seen: false,
              type: "alert",
            });

            console.log(
              `✔ reminder for parent ${parentRef.id}, child ${childRef.id}: ${body}`,
            );
          } catch (err) {
            console.error(`⚠ error for child ${childRef.path}:`, err);
          }
        }
      }

      return null;
    });
