const admin = require("firebase-admin/app");
admin.initializeApp();

const checkEmail = require("./check_email.js");
exports.checkEmail = checkEmail.checkEmail;
const checkUsername = require("./check_username.js");
exports.checkUsername = checkUsername.checkUsername;
const usernameCheck = require("./username_check.js");
exports.usernameCheck = usernameCheck.usernameCheck;
const respondToFriendRequest = require("./respond_to_friend_request.js");
exports.respondToFriendRequest = respondToFriendRequest.respondToFriendRequest;
const sendFriendRequest = require("./send_friend_request.js");
exports.sendFriendRequest = sendFriendRequest.sendFriendRequest;
const sendReminder = require("./send_reminder.js");
exports.sendReminder = sendReminder.sendReminder;
