const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

exports.sendFriendRequest = functions.https.onCall(async (data, context) => {
  const db = admin.firestore();
  const FieldValue = admin.firestore.FieldValue;

  if (!context.auth) {
    throw new functions.https.HttpsError("unauthenticated", "Sign in required");
  }
  const me = context.auth.uid;
  const target = String(data.targetUid || "");

  if (!target || target === me) {
    throw new functions.https.HttpsError("invalid-argument", "Invalid target");
  }

  const myRef = db.collection("users").doc(me);
  const targetRef = db.collection("users").doc(target);

  return db.runTransaction(async (tx) => {
    const [mySnap, targetSnap] = await Promise.all([
      tx.get(myRef),
      tx.get(targetRef),
    ]);

    if (!targetSnap.exists) {
      throw new functions.https.HttpsError("not-found", "User not found");
    }

    const myFriends = mySnap.get("friends") || [];
    const myRequests = mySnap.get("friendRequests") || [];
    const theirRequests = targetSnap.get("friendRequests") || [];

    if (theirRequests.includes(me))
      return "You already sent a request to this user.";
    if (myFriends.includes(target)) return "You're already friends.";
    if (myRequests.includes(target))
      return "This user already sent you a request. Check your requests to accept.";

    tx.update(targetRef, { friendRequests: FieldValue.arrayUnion(me) });
    return "Friend request sent!";
  });
});
