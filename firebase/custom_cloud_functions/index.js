const admin = require("firebase-admin/app");
admin.initializeApp();

const createChildren = require("./create_children.js");
exports.createChildren = createChildren.createChildren;
const claimMoodBadges = require("./claim_mood_badges.js");
exports.claimMoodBadges = claimMoodBadges.claimMoodBadges;
const claimCircleBadges = require("./claim_circle_badges.js");
exports.claimCircleBadges = claimCircleBadges.claimCircleBadges;
const claimDayBadges = require("./claim_day_badges.js");
exports.claimDayBadges = claimDayBadges.claimDayBadges;
const missedMoodCheckin = require("./missed_mood_checkin.js");
exports.missedMoodCheckin = missedMoodCheckin.missedMoodCheckin;
const moodInstabilityAlert = require("./mood_instability_alert.js");
exports.moodInstabilityAlert = moodInstabilityAlert.moodInstabilityAlert;
const childCheckinReminder = require("./child_checkin_reminder.js");
exports.childCheckinReminder = childCheckinReminder.childCheckinReminder;
const onChildReportCreate = require("./on_child_report_create.js");
exports.onChildReportCreate = onChildReportCreate.onChildReportCreate;
