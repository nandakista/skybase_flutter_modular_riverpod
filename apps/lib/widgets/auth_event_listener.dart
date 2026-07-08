import 'package:app/core/auth/auto_logout_notifier.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/third_parties.dart';

class AuthEventListener extends HookConsumerWidget {
  const AuthEventListener({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ✅ ENABLED: Auto-logout functionality
    // Initialize AutoLogoutNotifier to handle session expiration
    useEffect(() {
      ref.read(autoLogoutProvider);
      return null;
    }, []);

    return child;
  }
}
