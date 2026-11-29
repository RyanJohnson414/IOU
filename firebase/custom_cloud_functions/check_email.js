const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

// Change these to match your Firestore setup
const USERS_COLLECTION = "users";
const EMAIL_FIELD = "email";

exports.checkEmail = functions.https.onCall(async (data, context) => {
  const email = String((data && data.email) || "")
    .trim()
    .toLowerCase();

  if (!email) {
    throw new functions.https.HttpsError("invalid-argument", "Missing email");
  }

  const snapshot = await admin
    .firestore()
    .collection(USERS_COLLECTION)
    .where(EMAIL_FIELD, "==", email)
    .limit(1)
    .get();

  return (!snapshot.empty).toString();
});
