const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

exports.respondToFriendRequest = functions.https.onCall(
  async (data, context) => {
    const db = admin.firestore();
    const FieldValue = admin.firestore.FieldValue;

    if (!context.auth) {
      throw new functions.https.HttpsError(
        "unauthenticated",
        "Sign in required",
      );
    }
    const me = context.auth.uid;
    const sender = String(data.senderUid || "");
    const accept = data.accept === true;

    if (!sender || sender === me) {
      throw new functions.https.HttpsError(
        "invalid-argument",
        "Invalid sender",
      );
    }

    const myRef = db.collection("users").doc(me);
    const senderRef = db.collection("users").doc(sender);

    return db.runTransaction(async (tx) => {
      const mySnap = await tx.get(myRef);
      const requests = mySnap.get("friendRequests") || [];

      if (!requests.includes(sender)) {
        return "This request no longer exists.";
      }

      // Remove the request (stored as a UID string)
      tx.update(myRef, { friendRequests: FieldValue.arrayRemove(sender) });

      if (accept) {
        // Friends are stored as document references
        tx.update(myRef, { friends: FieldValue.arrayUnion(senderRef) });
        tx.update(senderRef, { friends: FieldValue.arrayUnion(myRef) });
        return "Friend request accepted!";
      }

      return "Friend request declined.";
    });
  },
);
