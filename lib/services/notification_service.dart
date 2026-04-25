import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
  FlutterLocalNotificationsPlugin();

  // ── Initialisation ──────────────────────────────────────────────────
  Future<void> initialize() async {
    tz.initializeTimeZones();

    const androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const settings = InitializationSettings(android: androidSettings);

    await _notifications.initialize(
      settings: settings,
    );

    // ✅ Créer le canal Android explicitement
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'kidlearn_channel',
      'KidLearn Notifications',
      description: 'Rappels KidLearn',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
    );

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.createNotificationChannel(channel);

    // ✅ Demander permission (Android 13+)
    await androidPlugin?.requestNotificationsPermission();
  }

  // ── Notification immédiate (test) ───────────────────────────────────
  Future<void> sendTestNotification() async {
    const androidDetails = AndroidNotificationDetails(
      'kidlearn_channel',
      'KidLearn Notifications',
      channelDescription: 'Rappels KidLearn',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      icon: '@mipmap/ic_launcher',
    );

    const details = NotificationDetails(android: androidDetails);

    await _notifications.show(
      id: 0,
      title: '📚 KidLearn',
      body: 'Test notification 🚀',
      notificationDetails: details,
    );
  }

  // ── Notification quotidienne à 10h ──────────────────────────────────
  Future<void> scheduleDailyNotification() async {
    const androidDetails = AndroidNotificationDetails(
      'kidlearn_channel',
      'KidLearn Notifications',
      channelDescription: 'Rappel quotidien pour apprendre',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      icon: '@mipmap/ic_launcher',
    );

    const details = NotificationDetails(android: androidDetails);

    await _notifications.zonedSchedule(
      id: 1,
      title: '📚 KidLearn',
      body: 'C\'est l\'heure d\'apprendre ! 🌍',
      scheduledDate: _nextInstanceOfTime(10, 0),
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  // ── Annuler toutes les notifications ────────────────────────────────
  Future<void> cancelAll() async => await _notifications.cancelAll();

  // ── Helper ──────────────────────────────────────────────────────────
  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
        tz.local, now.year, now.month, now.day, hour, minute);
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}