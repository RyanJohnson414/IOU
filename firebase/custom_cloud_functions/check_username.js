const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

// Change these to match your Firestore setup
const USERS_COLLECTION = "users";
const USERNAME_FIELD = "username";

exports.checkUsername = functions.https.onCall(async (data, context) => {
  const username = String((data && data.username) || "")
    .trim()
    .toLowerCase();

  if (!username) {
    throw new functions.https.HttpsError(
      "invalid-argument",
      "Missing username",
    );
  }

  const snapshot = await admin
    .firestore()
    .collection(USERS_COLLECTION)
    .where(USERNAME_FIELD, "==", username)
    .limit(1)
    .get();

  return (!snapshot.empty).toString();
});
