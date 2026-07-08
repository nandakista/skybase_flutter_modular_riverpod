import 'dart:async';

/// Authentication event types.
enum AuthEventType {
  /// User was logged out (e.g., due to 401, token expiry, etc.)
  loggedOut,
  sessionExpired,

  /// You can add other events like sessionExpired, tokenRefreshed, etc.
}

class AuthEvent {
  const AuthEvent({
    required this.type,
    this.message,
    this.data,
    this.timestamp,
  });

  final AuthEventType type;
  final String? message;
  final Map<String, dynamic>? data;
  final DateTime? timestamp;
}

/// Event bus for authentication events.
///
/// This allows decoupled communication between components,
/// especially useful for auto-logout on 401 errors.
class AuthEventBus {
  AuthEventBus._();
  static final AuthEventBus instance = AuthEventBus._();

  final _eventController = StreamController<AuthEvent>.broadcast();
  Stream<AuthEvent> get events => _eventController.stream;

  void emit(AuthEvent event) {
    if (!_eventController.isClosed) {
      _eventController.add(event);
    }
  }

  void emitLoggedOut({String? message, Map<String, dynamic>? data}) {
    emit(
      AuthEvent(
        type: AuthEventType.loggedOut,
        message: message,
        data: data,
        timestamp: DateTime.now(),
      ),
    );
  }

  void emitSessionExpired({String? message, Map<String, dynamic>? data}) {
    emit(
      AuthEvent(
        type: AuthEventType.sessionExpired,
        message: message,
        data: data,
        timestamp: DateTime.now(),
      ),
    );
  }

  void dispose() {
    _eventController.close();
  }
}
