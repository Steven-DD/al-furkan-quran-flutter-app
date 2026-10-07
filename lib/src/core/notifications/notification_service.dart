import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import "package:al_furkan/src/utils/ui_l10n.dart";

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() {
    return _instance;
  }

  NotificationService._internal();

  static String khatmaChannelKey = 'smart_khatma_channel';
  static String werdChannelKey = 'daily_werd_channel';

  Future<void> initialize() async {
    await AwesomeNotifications().initialize(
      // set the icon to null if you want to use the default app icon
      null,
      [
        NotificationChannel(
          channelGroupKey: 'khatma_group',
          channelKey: khatmaChannelKey,
          channelName: UiL10n.tStatic('إشعارات الختمة الذكية'),
          channelDescription: UiL10n.tStatic('تنبيهات لمتابعة الختمة الذكية'),
          defaultColor: const Color(0xFF0F8C69), // App default green
          ledColor: Colors.white,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          criticalAlerts: true,
        ),
        NotificationChannel(
          channelGroupKey: 'werd_group',
          channelKey: werdChannelKey,
          channelName: UiL10n.tStatic('إشعارات الورد اليومي'),
          channelDescription: UiL10n.tStatic('تذكير بقراءة الورد اليومي من القرآن'),
          defaultColor: const Color(0xFF0F8C69),
          ledColor: Colors.white,
          importance: NotificationImportance.Default,
        )
      ],
      channelGroups: [
        NotificationChannelGroup(
            channelGroupKey: 'khatma_group', channelGroupName: UiL10n.tStatic('الختمة الذكية')),
        NotificationChannelGroup(
            channelGroupKey: 'werd_group', channelGroupName: UiL10n.tStatic('الورد اليومي'))
      ],
      debug: false,
    );
  }

  Future<bool> requestPermission() async {
    bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
    if (!isAllowed) {
      isAllowed = await AwesomeNotifications().requestPermissionToSendNotifications();
    }
    return isAllowed;
  }

  Future<void> scheduleDailyWerdReminder({
    required TimeOfDay time,
    String? title,
    String? body,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: 100, // Fixed ID for daily werd
        channelKey: werdChannelKey,
        title: UiL10n.tStatic(title ?? 'حان وقت الورد اليومي'),
        body: UiL10n.tStatic(body ?? 'لا تنسَ نصيبك من القرآن اليوم، نور قلبك بآياته.'),
        category: NotificationCategory.Reminder,
        wakeUpScreen: true,
      ),
      schedule: NotificationCalendar(
        hour: time.hour,
        minute: time.minute,
        second: 0,
        millisecond: 0,
        repeats: true, // Daily repeat
      ),
    );
  }

  Future<void> scheduleKhatmaReminder({
    required int id,
    required DateTime scheduleTime,
    String? title,
    String? body,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: id,
        channelKey: khatmaChannelKey,
        title: UiL10n.tStatic(title ?? 'تذكير الختمة الذكية'),
        body: UiL10n.tStatic(body ?? 'موعد قراءة الجزء المخصص لختمتك'),
        category: NotificationCategory.Alarm,
        wakeUpScreen: true,
      ),
      schedule: NotificationCalendar.fromDate(date: scheduleTime),
    );
  }

  Future<void> cancelDailyWerdReminder() async {
    await AwesomeNotifications().cancel(100);
  }

  Future<void> cancelKhatmaReminder(int id) async {
    await AwesomeNotifications().cancel(id);
  }

  Future<void> cancelAll() async {
    await AwesomeNotifications().cancelAll();
  }
}