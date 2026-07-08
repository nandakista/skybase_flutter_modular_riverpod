import 'package:app_routes/app_routes.dart';
import 'package:commons/commons.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/third_parties.dart';

class TalkerDebugButton extends HookWidget {
  const TalkerDebugButton({super.key, required this.config});
  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    if (!config.showTalkerDebugButton) {
      return const SizedBox.shrink();
    }
    const double size = 56;
    const double margin = 16;
    final mediaSize = MediaQuery.sizeOf(context);
    final padding = MediaQuery.of(context).padding;

    Offset clampOffset(Offset offset) {
      const minX = margin;
      final minY = margin + padding.top;
      final maxX = mediaSize.width - size - margin;
      final maxY = mediaSize.height - size - margin - padding.bottom;
      return Offset(offset.dx.clamp(minX, maxX), offset.dy.clamp(minY, maxY));
    }

    final initialPosition = clampOffset(
      Offset(
        mediaSize.width - size - margin,
        mediaSize.height - size - margin - padding.bottom,
      ),
    );
    final position = useState<Offset>(initialPosition);

    useEffect(() {
      position.value = clampOffset(position.value);
      return null;
    }, [mediaSize.width, mediaSize.height, padding.top, padding.bottom]);

    void openTalker() {
      final navigator =
          AppRouter.rootNavigatorKey.currentState ??
          Navigator.of(context, rootNavigator: true);
      // Log comprehensive debug info before opening TalkerScreen
      final allHistory = AppLogger.history;
      final httpLogs = allHistory.where((log) {
        final message = log.message?.toLowerCase() ?? '';
        return message.contains('http') ||
            message.contains('dio') ||
            message.contains('post') ||
            message.contains('get');
      }).length;

      AppLogger.debug(
        '[TalkerDebug] Opening TalkerScreen with ${allHistory.length} total logs ($httpLogs HTTP logs)',
      );

      // Log last 5 entries for verification
      for (var i = 0; i < 5 && i < allHistory.length; i++) {
        final log = allHistory[allHistory.length - 1 - i];
        final message = log.message ?? '';
        final preview = message.length > 100
            ? '${message.substring(0, 100)}...'
            : message;
        AppLogger.debug('[TalkerDebug] Recent log ${i + 1}: $preview');
      }

      navigator.push(
        MaterialPageRoute<void>(
          builder: (context) => TalkerScreen(talker: AppLogger.instance),
        ),
      );
    }

    return Positioned(
      left: position.value.dx,
      top: position.value.dy,
      child: Semantics(
        button: true,
        label: 'Open debug logs',
        child: GestureDetector(
          onPanUpdate: (details) {
            position.value = clampOffset(position.value + details.delta);
          },
          onTap: openTalker,
          child: const Material(
            color: Colors.orange,
            elevation: 6,
            shape: CircleBorder(),
            child: SizedBox(
              height: size,
              width: size,
              child: Icon(Icons.bug_report, color: Colors.white, size: 26),
            ),
          ),
        ),
      ),
    );
  }
}
