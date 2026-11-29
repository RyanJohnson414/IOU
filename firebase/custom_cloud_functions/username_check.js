const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

// Change these to match your Firestore setup
const USERS_COLLECTION = "users";
const USERNAME_FIELD = "username";

exports.usernameCheck = functions.https.onRequest(async (req, res) => {
  // Optional CORS, so web apps can call it from a browser
  res.set("Access-Control-Allow-Origin", "*");

  // Supports ?username=bob or /checkUsername/bob
  const raw = req.query.username || req.path.split("/").filter(Boolean)[0];
  const username = String(raw || "")
    .trim()
    .toLowerCase();

  if (!username) {
    res.status(400).json({ error: "Missing username" });
    return;
  }

  try {
    const snapshot = await admin
      .firestore()
      .collection(USERS_COLLECTION)
      .where(USERNAME_FIELD, "==", username)
      .limit(1)
      .get();

    res.status(200).json({ taken: !snapshot.empty });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Internal error" });
  }
});
