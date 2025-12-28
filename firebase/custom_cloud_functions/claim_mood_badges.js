const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

const db = admin.firestore();

exports.claimMoodBadges = functions.https.onCall(async (data, context) => {
  // 1) Validate input
  const userId = data.userId;
  if (typeof userId !== "string") {
    throw new functions.https.HttpsError(
      "invalid-argument",
      "Must provide userId as a string.",
    );
  }

  // 2) Use the correct users path
  const userRef = db.collection("users").doc(userId);
  const claimedBadgesRef = userRef.collection("claimed_badges");
  const defsRef = db.collection("badgeDefinitions");

  // 3) Load mood definitions
  const defsSnap = await defsRef.where("category", "==", "mood").get();
  console.log(`Found ${defsSnap.size} mood definitions`);

  // 4) Load existing claims
  const claimedSnap = await claimedBadgesRef.get();
  const claimedIds = new Set(
    claimedSnap.docs
      .map((doc) => doc.data().badgeRef)
      .filter((ref) => ref && ref.id)
      .map((ref) => ref.id),
  );
  console.log(`Already claimed:`, [...claimedIds]);

  // 5) Read streakCount
  const profileSnap = await userRef.get();
  const profileData = profileSnap.exists ? profileSnap.data() : {};
  const streakCount = profileData.child_moodStreakCount || 0;
  console.log(`Current moodStreakCount = ${streakCount}`);

  // 6) Figure out what to claim
  const toClaim = [];
  defsSnap.docs.forEach((defDoc) => {
    const { subtype, threshold } = defDoc.data();
    const badgeId = defDoc.id;
    if (claimedIds.has(badgeId)) return;

    if (subtype === "firstVote" || subtype === "fullDay") {
      toClaim.push(badgeId);
    } else if (subtype === "streak" && streakCount >= threshold) {
      toClaim.push(badgeId);
    }
  });
  console.log(`Badges to claim:`, toClaim);

  // 7) Batch-write new claims
  if (toClaim.length) {
    const batch = db.batch();
    toClaim.forEach((badgeId) => {
      const newDoc = claimedBadgesRef.doc(); // auto-ID
      const defDoc = defsRef.doc(badgeId);
      batch.set(newDoc, {
        badgeRef: defDoc,
        dateClaimed: admin.firestore.FieldValue.serverTimestamp(),
      });
    });
    await batch.commit();
    console.log(`Committed ${toClaim.length} new badge docs.`);
  } else {
    console.log(`Nothing to claim.`);
  }

  return { claimed: toClaim };
});
