const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

const SLOT_CONFIG = {
  morning: {
    field: "parent_MorningCheckin",
    threshold: 1,
    title: "Напомняне за гласуване",
    body: "Добро утро! Как се чувстваш днес? Не забравяй да гласуваш настроението си.",
  },
  afternoon: {
    field: "parent_AfternoonCheckin",
    threshold: 2,
    title: "Напомняне за гласуване",
    body: "Привет! Имаш ли 2 гласувания днес? Сподели как се чувстваш.",
  },
  evening: {
    field: "parent_EveningCheckin",
    threshold: 3,
    title: "Напомняне за гласуване",
    body: "Вечерно напомняне: Последна възможност за днес да гласуваш настроението си.",
  },
};

// ---------- Timezone helpers (no external deps) ----------
const SOFIA_ZONE = "Europe/Sofia";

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

function findSofiaMidnightUTC(year, month0based, day) {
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
  return new Date(pivotUtc);
}

function computeSofiaNowAndDayWindow() {
  const now = new Date();
  const parts = sofiaParts(now);

  const hh = String(parts.hour).padStart(2, "0");
  const mm = String(parts.minute).padStart(2, "0");
  const currentTimeString = `${hh}:${mm}`;

  const year = parts.year;
  const month0 = parts.month - 1;
  const day = parts.day;
  const month = String(parts.month).padStart(2, "0");
  const dayStr = String(day).padStart(2, "0");
  const todayDateStr = `${String(year)}-${month}-${dayStr}`;

  const startTodayUtcDate = findSofiaMidnightUTC(year, month0, day);
  const startTomorrowUtcDate = new Date(
    startTodayUtcDate.getTime() + 24 * 60 * 60 * 1000,
  );

  return {
    currentTimeString,
    todayDateStr,
    startTodayUtcDate,
    startTomorrowUtcDate,
  };
}

exports.childCheckinReminder = functions.pubsub
  .schedule("0,30 * * * *") // every 30 minutes
  .timeZone("UTC")
  .onRun(async () => {
    const db = admin.firestore();
    const messaging = admin.messaging();

    const {
      currentTimeString,
      todayDateStr,
      startTodayUtcDate,
      startTomorrowUtcDate,
    } = computeSofiaNowAndDayWindow();

    const todayTs = admin.firestore.Timestamp.fromDate(startTodayUtcDate);
    const tomorrowTs = admin.firestore.Timestamp.fromDate(startTomorrowUtcDate);

    // fetch all parents
    const parentsSnap = await db
      .collection("users")
      .where("type", "==", "parent")
      .get();

    for (const parentDoc of parentsSnap.docs) {
      const parentRef = parentDoc.ref;
      const pd = parentDoc.data();

      // must have main alerts + children reminders enabled
      if (
        pd.parent_ParentAlertsBool !== true ||
        pd.parent_ChildrenRemindersBool !== true
      ) {
        continue;
      }

      // determine which slot(s) match current time
      const matchingSlots = [];
      for (const [slotKey, cfg] of Object.entries(SLOT_CONFIG)) {
        const raw = pd[cfg.field];

        // NEW: allow turning a slot OFF if dropdown value is "Изкл."
        if (typeof raw === "string" && raw.trim() === "Изкл.") {
          continue; // slot is disabled for this parent
        }

        if (typeof raw === "string" && raw.trim() === currentTimeString) {
          matchingSlots.push(slotKey);
        }
      }
      if (matchingSlots.length === 0) continue;

      const children = Array.isArray(pd.parent_Children)
        ? pd.parent_Children
        : [];
      for (const childRef of children) {
        try {
          // count today's mood reports for the child (Sofia-local day)
          const reportsSnap = await db
            .collection("childReports")
            .where("childRef", "==", childRef)
            .where("type", "==", "mood")
            .where("dateCreated", ">=", todayTs)
            .where("dateCreated", "<", tomorrowTs)
            .get();
          const voteCount = reportsSnap.size;

          for (const slotKey of matchingSlots) {
            const cfg = SLOT_CONFIG[slotKey];
            // skip if child already met threshold
            if (voteCount >= cfg.threshold) continue;

            // dedupe: parent+child+slot+date
            const existing = await db
              .collection("childCheckinReminders")
              .where("parent", "==", parentRef)
              .where("child", "==", childRef)
              .where("slot", "==", slotKey)
              .where("date", "==", todayDateStr)
              .limit(1)
              .get();
            if (!existing.empty) {
              continue; // already sent
            }

            // fetch child tokens (child is user with type=child)
            const tokenSnap = await childRef.collection("fcm_tokens").get();
            const tokens = tokenSnap.docs
              .map((d) => d.data().fcm_token)
              .filter((t) => typeof t === "string");

            // --- CHANGED previously: do not skip logging when tokens are empty ---
            if (tokens.length === 0) {
              console.log(
                `↳ no tokens for child ${childRef.id}, slot ${slotKey} — will still write reminder record`,
              );
            } else {
              // send push one-by-one
              for (const token of tokens) {
                await messaging.send({
                  token,
                  notification: {
                    title: cfg.title,
                    body: cfg.body,
                  },
                });
              }
            }

            // log the send to prevent duplicate in same slot/day (always write)
            await db.collection("childCheckinReminders").add({
              parent: parentRef,
              child: childRef,
              slot: slotKey,
              timeString: currentTimeString,
              date: todayDateStr,
              sentAt: admin.firestore.Timestamp.now(),
            });

            console.log(
              `Sent ${slotKey} reminder record for child ${childRef.id} (parent ${parentRef.id})`,
            );
          }
        } catch (err) {
          console.error(
            `Error for child ${childRef.path} of parent ${parentRef.id}:`,
            err,
          );
        }
      }
    }

    return null;
  });
