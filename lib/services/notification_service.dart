import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../models/bill_model.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() {
    return _instance;
  }

  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    // Local notifications are not supported on web
    if (kIsWeb) return;

    tz.initializeTimeZones();

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
        
    final DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      onDidReceiveLocalNotification: (id, title, body, payload) async {},
    );

    final InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) async {},
    );
  }

  Future<void> requestPermissions() async {
    // Local notifications are not supported on web
    if (kIsWeb) return;

    // Use a try-catch to gracefully handle unsupported platforms
    try {
      final androidImplementation =
          _notificationsPlugin.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      if (androidImplementation != null) {
        await androidImplementation.requestNotificationsPermission();
        return;
      }

      final iosImplementation =
          _notificationsPlugin.resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>();
      if (iosImplementation != null) {
        await iosImplementation.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
      }
    } catch (e) {
      debugPrint('NotificationService: Could not request permissions: $e');
    }
  }

  Future<void> scheduleBillReminder(Bill bill) async {
    if (kIsWeb) return;
    if (bill.id == null || bill.isPaid) return;

    // Schedule for 24 hours before due date at 9:00 AM
    final scheduledDate = bill.dueDate.subtract(const Duration(days: 1));
    var scheduledTime = DateTime(scheduledDate.year, scheduledDate.month, scheduledDate.day, 9, 0);

    // If the scheduled time is already in the past, skip scheduling
    if (scheduledTime.isBefore(DateTime.now())) return;

    final tz.TZDateTime tzScheduledTime = tz.TZDateTime.from(scheduledTime, tz.local);

    final int notificationId = bill.id.hashCode;

    await _notificationsPlugin.zonedSchedule(
      notificationId,
      'Bill Reminder: ${bill.name}',
      'Friendly reminder to pay your ${bill.name} bill of ₹${bill.amount.toStringAsFixed(2)} by tomorrow.',
      tzScheduledTime,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'billsnap_reminders',
          'Bill Reminders',
          channelDescription: 'Notifications for upcoming bills',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(
          sound: 'default.wav',
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dateAndTime,
    );
  }

  Future<void> cancelReminder(String billId) async {
    if (kIsWeb) return;
    await _notificationsPlugin.cancel(billId.hashCode);
  }
}
