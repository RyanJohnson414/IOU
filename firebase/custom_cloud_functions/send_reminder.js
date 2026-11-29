const functions = require("firebase-functions");
const admin = require("firebase-admin");

exports.sendReminder = functions
  .region("us-central1")
  .https.onCall(async (data, context) => {
    const fail = (code, message) => {
      throw new functions.https.HttpsError(code, message);
    };

    if (!context.auth) {
      fail("unauthenticated", "Sign in to send a reminder.");
    }

    const iouId = data.iouId;
    if (typeof iouId !== "string" || !/^[A-Za-z0-9_-]{1,128}$/.test(iouId)) {
      fail("invalid-argument", "A valid IOU ID is required.");
    }

    const db = admin.firestore();
    const sender = db.collection("users").doc(context.auth.uid);
    const iou = db.collection("IOUs").doc(iouId);
    const reminder = db.collection("iouReminders").doc();
    const cooldown = db.collection("iouReminderCooldowns").doc(iouId);

    const details = await db.runTransaction(async (transaction) => {
      const slip = (await transaction.get(iou)).data();

      if (!slip || slip.owner?.path !== sender.path) {
        fail("permission-denied", "Only the person owed can send a reminder.");
      }

      if (slip.isOpen !== true || slip.status === "settled") {
        fail("failed-precondition", "This IOU is no longer outstanding.");
      }

      const recipient = slip.recipient;
      if (
        recipient?.parent?.path !== "users" ||
        recipient.path === sender.path
      ) {
        fail("failed-precondition", "This IOU has no valid recipient.");
      }

      const lastSent = (await transaction.get(cooldown)).get("sentAt");
      const remaining = lastSent
        ? lastSent.toMillis() + 24 * 60 * 60 * 1000 - Date.now()
        : 0;

      if (remaining > 0) {
        fail(
          "resource-exhausted",
          `You already sent a reminder. Try again in ${Math.ceil(
            remaining / 60000,
          )} minutes.`,
        );
      }

      const senderProfile = (await transaction.get(sender)).data();
      const recipientProfile = (await transaction.get(recipient)).data();

      if (!recipientProfile) {
        fail("failed-precondition", "The recipient is unavailable.");
      }

      const sentAt = admin.firestore.FieldValue.serverTimestamp();

      transaction.create(reminder, {
        iou,
        sender,
        recipient,
        sentAt,
      });
      transaction.set(cooldown, { sentAt });

      return {
        recipient,
        recipientName:
          recipientProfile.full_name ||
          recipientProfile.username ||
          "your friend",
        senderName:
          senderProfile?.full_name || senderProfile?.username || "A friend",
        pushEnabled: recipientProfile.notifications !== false,
        description: slip.description || slip.title || "an IOU",
        value:
          slip.type === "monetary" && Number.isFinite(slip.monetaryValue)
            ? `$${slip.monetaryValue.toFixed(2)}`
            : slip.title || "",
      };
    });

    let pushSent = false;

    if (details.pushEnabled) {
      try {
        const tokenDocs = await details.recipient
          .collection("fcm_tokens")
          .get();

        const tokens = [
          ...new Set(
            tokenDocs.docs
              .map((doc) => doc.get("fcm_token"))
              .filter((token) => typeof token === "string" && token.length > 0),
          ),
        ];

        for (let offset = 0; offset < tokens.length; offset += 500) {
          const result = await admin.messaging().sendEachForMulticast({
            tokens: tokens.slice(offset, offset + 500),
            notification: {
              title: `IOU reminder from ${details.senderName}`.slice(0, 120),
              body: [details.description, details.value]
                .filter(Boolean)
                .join(" · ")
                .slice(0, 240),
            },
            data: {
              iouId,
              reminderId: reminder.id,
            },
          });

          pushSent = pushSent || result.successCount > 0;
        }
      } catch (error) {
        console.warn("Reminder saved; push unavailable", {
          reminderId: reminder.id,
          code: error.code || "unknown",
        });
      }
    }

    return {
      recipientName: details.recipientName,
      pushSent,
      reminderId: reminder.id,
    };
  });
