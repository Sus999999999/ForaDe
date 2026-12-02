import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

enum NotificationType {
  chatMessage,
  stayConfirmed,
  stayEnded,
  system,
}

class AppNotification {
  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final Map<String, dynamic>? payload;
  final DateTime timestamp;

  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    this.payload,
    required this.timestamp,
  });
}

/// Servicio centralizado de Notificaciones Locales y en Tiempo Real (in-app).
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final _controller = StreamController<AppNotification>.broadcast();

  /// Flujo reactivo de notificaciones para consumir en la interfaz.
  Stream<AppNotification> get onNotification => _controller.stream;

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _androidChannel =
      AndroidNotificationChannel(
    'forade_chat_channel',
    'Mensajes de Forade',
    description: 'Notificaciones prioritarias para mensajes de chat y rentas.',
    importance: Importance.max,
    playSound: true,
  );

  bool _initialized = false;

  /// Inicializa el canal de notificaciones locales para Android.
  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    try {
      const initializationSettingsAndroid =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const initializationSettings = InitializationSettings(
        android: initializationSettingsAndroid,
      );
      await _localNotifications.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: (response) {
          debugPrint(
            '👆 [NotificationService] Toque en notificación local: ${response.payload}',
          );
        },
      );

      final androidPlugin = _localNotifications
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      await androidPlugin?.createNotificationChannel(_androidChannel);
      await androidPlugin?.requestNotificationsPermission();

      debugPrint('🔔 [NotificationService] Inicializado correctamente.');
    } catch (e) {
      debugPrint('⚠️ [NotificationService] Error al inicializar notificaciones: $e');
    }
  }

  /// Dispara una notificación dentro de la aplicación y en la barra local de Android.
  void showNotification({
    required String title,
    required String body,
    required NotificationType type,
    Map<String, dynamic>? payload,
  }) {
    final notification = AppNotification(
      id: 'notif-${DateTime.now().microsecondsSinceEpoch}',
      title: title,
      body: body,
      type: type,
      payload: payload,
      timestamp: DateTime.now(),
    );

    _controller.add(notification);
    debugPrint('🔔 [NotificationService] ${notification.title}: ${notification.body}');
  }

  /// Notifica un mensaje nuevo de chat recibido en pantalla distinta.
  void notifyNewChatMessage({
    required String senderName,
    required String message,
    required String conversationId,
  }) {
    showNotification(
      title: 'Mensaje de $senderName',
      body: message,
      type: NotificationType.chatMessage,
      payload: {'conversationId': conversationId},
    );
  }

  /// Notifica la confirmación y registro de una renta / estancia aprobada.
  void notifyStayConfirmed({
    required String apartmentTitle,
    required String tenantName,
  }) {
    showNotification(
      title: '¡Renta confirmada!',
      body: 'Se ha registrado la estancia de $tenantName en "$apartmentTitle".',
      type: NotificationType.stayConfirmed,
      payload: {'apartmentTitle': apartmentTitle},
    );
  }

  /// Notifica el término de una estancia o renta.
  void notifyStayEnded({
    required String apartmentTitle,
  }) {
    showNotification(
      title: 'Renta finalizada',
      body: 'La estancia en "$apartmentTitle" ha concluido exitosamente.',
      type: NotificationType.stayEnded,
      payload: {'apartmentTitle': apartmentTitle},
    );
  }

  void dispose() {
    _controller.close();
  }
}
