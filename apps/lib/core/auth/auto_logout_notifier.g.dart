// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auto_logout_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Notifier for handling automatic logout when session expires.
///
/// This notifier listens to [AuthEventBus] events and handles the auto logout
/// flow when a 401 Unauthorized or session expired event is received.
///
/// **Features**:
/// - Listens to `AuthEventType.loggedOut` and `AuthEventType.sessionExpired`
/// - Debounces multiple simultaneous 401 errors (shows dialog only once)
/// - Shows non-dismissible session expired dialog
/// - Executes logout flow after user acknowledges
/// - Comprehensive logging for debugging
///
/// **Flow**:
/// 1. API returns 401 → AuthInterceptor emits event
/// 2. Notifier receives event
/// 3. Check if already processing logout (debouncing)
/// 4. Show session expired dialog (non-dismissible)
/// 5. User presses OK
/// 6. Execute logout (clear tokens, invalidate providers)
/// 7. Router auto-redirects to login (via auth state change)
///
/// **Usage**:
/// In `app.dart`, initialize the controller on app startup:
/// ```dart
/// useEffect(() {
///   ref.read(autoLogoutNotifierProvider);
///   return null;
/// }, []);
/// ```

@ProviderFor(AutoLogoutNotifier)
const autoLogoutProvider = AutoLogoutNotifierProvider._();

/// Notifier for handling automatic logout when session expires.
///
/// This notifier listens to [AuthEventBus] events and handles the auto logout
/// flow when a 401 Unauthorized or session expired event is received.
///
/// **Features**:
/// - Listens to `AuthEventType.loggedOut` and `AuthEventType.sessionExpired`
/// - Debounces multiple simultaneous 401 errors (shows dialog only once)
/// - Shows non-dismissible session expired dialog
/// - Executes logout flow after user acknowledges
/// - Comprehensive logging for debugging
///
/// **Flow**:
/// 1. API returns 401 → AuthInterceptor emits event
/// 2. Notifier receives event
/// 3. Check if already processing logout (debouncing)
/// 4. Show session expired dialog (non-dismissible)
/// 5. User presses OK
/// 6. Execute logout (clear tokens, invalidate providers)
/// 7. Router auto-redirects to login (via auth state change)
///
/// **Usage**:
/// In `app.dart`, initialize the controller on app startup:
/// ```dart
/// useEffect(() {
///   ref.read(autoLogoutNotifierProvider);
///   return null;
/// }, []);
/// ```
final class AutoLogoutNotifierProvider
    extends $NotifierProvider<AutoLogoutNotifier, void> {
  /// Notifier for handling automatic logout when session expires.
  ///
  /// This notifier listens to [AuthEventBus] events and handles the auto logout
  /// flow when a 401 Unauthorized or session expired event is received.
  ///
  /// **Features**:
  /// - Listens to `AuthEventType.loggedOut` and `AuthEventType.sessionExpired`
  /// - Debounces multiple simultaneous 401 errors (shows dialog only once)
  /// - Shows non-dismissible session expired dialog
  /// - Executes logout flow after user acknowledges
  /// - Comprehensive logging for debugging
  ///
  /// **Flow**:
  /// 1. API returns 401 → AuthInterceptor emits event
  /// 2. Notifier receives event
  /// 3. Check if already processing logout (debouncing)
  /// 4. Show session expired dialog (non-dismissible)
  /// 5. User presses OK
  /// 6. Execute logout (clear tokens, invalidate providers)
  /// 7. Router auto-redirects to login (via auth state change)
  ///
  /// **Usage**:
  /// In `app.dart`, initialize the controller on app startup:
  /// ```dart
  /// useEffect(() {
  ///   ref.read(autoLogoutNotifierProvider);
  ///   return null;
  /// }, []);
  /// ```
  const AutoLogoutNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'autoLogoutProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$autoLogoutNotifierHash();

  @$internal
  @override
  AutoLogoutNotifier create() => AutoLogoutNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$autoLogoutNotifierHash() =>
    r'dfb1569002bd04afc59b28da780116afcd902e39';

/// Notifier for handling automatic logout when session expires.
///
/// This notifier listens to [AuthEventBus] events and handles the auto logout
/// flow when a 401 Unauthorized or session expired event is received.
///
/// **Features**:
/// - Listens to `AuthEventType.loggedOut` and `AuthEventType.sessionExpired`
/// - Debounces multiple simultaneous 401 errors (shows dialog only once)
/// - Shows non-dismissible session expired dialog
/// - Executes logout flow after user acknowledges
/// - Comprehensive logging for debugging
///
/// **Flow**:
/// 1. API returns 401 → AuthInterceptor emits event
/// 2. Notifier receives event
/// 3. Check if already processing logout (debouncing)
/// 4. Show session expired dialog (non-dismissible)
/// 5. User presses OK
/// 6. Execute logout (clear tokens, invalidate providers)
/// 7. Router auto-redirects to login (via auth state change)
///
/// **Usage**:
/// In `app.dart`, initialize the controller on app startup:
/// ```dart
/// useEffect(() {
///   ref.read(autoLogoutNotifierProvider);
///   return null;
/// }, []);
/// ```

abstract class _$AutoLogoutNotifier extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
