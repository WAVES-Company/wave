import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wave/services/web_notifications.dart';

int reminderId(String taskId) {
  var h = 0x811c9dc5;
  for (final b in utf8.encode(taskId)) {
    h = (h ^ b) & 0xffffffff;
    h = (h * 403 + ((h & 0xff) << 24)) & 0xffffffff;
  }
  return h & 0x7fffffff;
}

int legacyReminderId(String taskId) => taskId.hashCode;

String _uid() => Supabase.instance.client.auth.currentUser?.id ?? '';

Future<bool> deleteServerReminders(Iterable<int> ids) async {
  final list = ids.toSet().toList();
  if (list.isEmpty) return true;
  if (kIsWeb) return webDeleteServerReminders(list);
  try {
    final uid = _uid();
    if (uid.isEmpty) return false;
    for (var i = 0; i < list.length; i += 200) {
      final part = list.sublist(i, i + 200 > list.length ? list.length : i + 200);
      await Supabase.instance.client
          .from('push_reminders')
          .delete()
          .eq('user_id', uid)
          .inFilter('reminder_id', part)
          .timeout(const Duration(seconds: 4));
    }
    return true;
  } catch (_) {
    return false;
  }
}

Future<void> _cancelLocal(Iterable<int> ids) async {
  if (kIsWeb) {
    await webCloseShownNotifications(ids);
    return;
  }
  final plugin = FlutterLocalNotificationsPlugin();
  for (final id in ids) {
    try {
      await plugin.cancel(id);
    } catch (_) {}
  }
}

Future<void> migrateReminderIds(Iterable<String> taskIds) async {
  final uid = _uid();
  if (uid.isEmpty) return;
  final prefs = await SharedPreferences.getInstance();
  final key = 'reminder_ids_v3_$uid';
  if (prefs.getBool(key) ?? false) return;
  final ids = taskIds.toSet();
  final fresh = ids.map(reminderId).toSet();
  final legacy = ids.map(legacyReminderId).where((id) => !fresh.contains(id)).toSet();
  await _cancelLocal(legacy);
  if (kIsWeb) {
    webClearReminderCache();
    if (!await deleteServerReminders(legacy)) return;
  }
  await prefs.setBool(key, true);
}

Future<void> cancelDoneReminders(Map<String, DateTime?> doneTasks) async {
  if (doneTasks.isEmpty) return;
  final ids = doneTasks.keys.map(reminderId).toSet();
  await _cancelLocal(ids);
  final uid = _uid();
  if (uid.isEmpty) return;
  final edge = DateTime.now().subtract(const Duration(days: 2));
  final serverIds = doneTasks.entries
      .where((e) => e.value == null || e.value!.isAfter(edge))
      .map((e) => reminderId(e.key))
      .toList()
    ..sort();
  if (serverIds.isEmpty) return;
  final prefs = await SharedPreferences.getInstance();
  final key = 'push_rem_done_sig_$uid';
  final sig = serverIds.join(',');
  if (prefs.getString(key) == sig) return;
  if (await deleteServerReminders(serverIds)) {
    await prefs.setString(key, sig);
  }
}

Future<void> cancelTaskReminders(Iterable<String> taskIds) async {
  final ids = taskIds.map(reminderId).toSet();
  if (ids.isEmpty) return;
  await _cancelLocal(ids);
  await deleteServerReminders(ids);
}

// this code was written by WAVES