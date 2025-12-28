const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

const db = admin.firestore();

exports.claimDayBadges = functions.https.onCall(async (data, context) => {
  // 1) Validate input
  const userId = data.userId;
  if (typeof userId !== "string") {
    throw new functions.https.HttpsError(
      "invalid-argument",
      'Must provide userId as a string, e.g. { userId: "abc123" }.',
    );
  }

  // 2) References
  const userRef = db.collection("users").doc(userId);
  const claimedBadgesRef = userRef.collection("claimed_badges");
  const defsRef = db.collection("badgeDefinitions");
  const reportsCollection = db.collection("childReports");

  // 3) Load all "day" badge definitions
  const defsSnap = await defsRef.where("category", "==", "day").get();

  // 4) Load already‐claimed badges
  const claimedSnap = await claimedBadgesRef.get();
  const claimedIds = new Set(
    claimedSnap.docs
      .map((doc) => doc.data().badgeRef)
      .filter((ref) => ref && ref.id)
      .map((ref) => ref.id),
  );

  // 5) Read the user’s day‐streak & total‐days from profile
  const profileSnap = await userRef.get();
  const profileData = profileSnap.exists ? profileSnap.data() : {};
  const streakCount = profileData.child_dayStreakCount || 0;
  const totalDays = profileData.child_dayTotalDays || 0;

  // 6) Determine which badges need claiming
  const toClaim = [];
  for (const defDoc of defsSnap.docs) {
    const badgeId = defDoc.id;
    const { subtype, threshold } = defDoc.data();

    // Skip already claimed
    if (claimedIds.has(badgeId)) continue;

    if (subtype === "firstVote") {
      // First full‐day completion ever
      toClaim.push(badgeId);
    } else if (subtype === "streak") {
      // 7‐day streak
      if (streakCount >= threshold) {
        toClaim.push(badgeId);
      }
    } else if (subtype === "count") {
      // 30 total full‐Day completions
      if (totalDays >= threshold) {
        toClaim.push(badgeId);
      }
    } else {
      // per‐question badges (energy, tasks, confidence, sleep, love, fun)
      const rptSnap = await reportsCollection
        .where("childRef", "==", userRef)
        .where("type", "==", "day")
        .where("subtype", "==", subtype)
        .get();
      if (rptSnap.size >= threshold) {
        toClaim.push(badgeId);
      }
    }
  }

  // 7) Batch‐write new claims
  if (toClaim.length > 0) {
    const batch = db.batch();
    for (const badgeId of toClaim) {
      const newDoc = claimedBadgesRef.doc(); // auto‐ID
      const defDoc = defsRef.doc(badgeId); // badgeDefinitions/{badgeId}
      batch.set(newDoc, {
        badgeRef: defDoc,
        dateClaimed: admin.firestore.FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
  }

  // 8) Return the newly claimed badge IDs
  return { claimed: toClaim };
});
