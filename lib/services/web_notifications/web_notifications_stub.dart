Future<bool> webNotificationsGranted() async => false;
Future<bool> webRequestNotificationPermission() async => false;
Future<void> webScheduleNotification(int id, String title, String body, DateTime when) async {}
void webCancelNotification(int id) {}
Future<void> webCloseShownNotifications(Iterable<int> ids) async {}
Future<bool> webDeleteServerReminders(Iterable<int> ids) async => false;
void webClearReminderCache() {}
Future<void> webCancelAllNotifications() async {}
Future<void> webSetShowText(bool value) async {}
Future<void> webEnsurePushKey() async {}
Future<void> webLinkPushDevice(String deviceId) async {}

// this code was written by WAVES