const functions = require("firebase-functions");
const admin = require("firebase-admin");
const crypto = require("crypto");
// (no admin.initializeApp() here per your boilerplate)

exports.createChildren = functions.https.onCall(async (data, context) => {
  // 0) Ensure caller is signed in
  if (!context.auth) {
    throw new functions.https.HttpsError(
      "unauthenticated",
      "You must be signed in to add children.",
    );
  }

  // 1) Firestore reference
  const db = admin.firestore();

  // 2) Auth & role check
  const parentUid = context.auth.uid;
  const parentRef = db.collection("users").doc(parentUid);
  const parentSnap = await parentRef.get();
  if (!parentSnap.exists || parentSnap.data().type !== "parent") {
    throw new functions.https.HttpsError(
      "permission-denied",
      "Only parents may add children.",
    );
  }

  // 3) Validate input
  const childrenList = data.childrenList;
  if (!Array.isArray(childrenList)) {
    throw new functions.https.HttpsError(
      "invalid-argument",
      "Expected an array of children.",
    );
  }

  // 4) Process each child entry
  const created = await Promise.all(
    childrenList.map(async (child) => {
      const { name, age, key, avatar, sex } = child;

      // 4a) Validate fields, including new sex field
      if (
        typeof name !== "string" ||
        typeof age !== "number" ||
        typeof key !== "string" ||
        typeof avatar !== "string" ||
        typeof sex !== "string" ||
        !["boy", "girl"].includes(sex)
      ) {
        throw new functions.https.HttpsError(
          "invalid-argument",
          'Each child must have { name: string, age: number, key: string, avatar: string, sex: "boy"|"girl" }.',
        );
      }

      // 4b) Create Auth user
      const { uid: childUid } = await admin.auth().createUser({
        displayName: name,
      });

      // 4c) Derive credentials
      const email = `${childUid}@kids.erap`;
      const loginCode = crypto.randomBytes(4).toString("hex"); // e.g. "9f3a1b7c"

      // 4d) Set email & password
      await admin.auth().updateUser(childUid, {
        email,
        password: loginCode,
      });

      // 4e) Write child's Firestore profile with avatar and sex
      const childRef = db.collection("users").doc(childUid);
      await childRef.set({
        type: "child",
        child_ParentNickname: name,
        child_Age: age,
        child_Sex: sex,
        child_ParentAvatar: avatar,
        child_ParentRefs: [parentRef],
        created_time: admin.firestore.FieldValue.serverTimestamp(),
      });

      // 4f) Link child into parent's array
      await parentRef.update({
        parent_Children: admin.firestore.FieldValue.arrayUnion(childRef),
      });

      // 4g) Emit a one-time loginCode doc
      await db.collection("loginCodes").add({
        code: loginCode,
        childRef: childRef,
        parentRefs: [parentRef],
        created_time: admin.firestore.FieldValue.serverTimestamp(),
        used: false,
      });

      // 4h) Return UI payload
      return { key, childUid, email, password: loginCode };
    }),
  );

  // 5) Return result
  return { created };
});
