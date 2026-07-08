import 'package:app_routes/app_routes.dart';
import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/third_parties.dart';

class DbViewerButton extends HookConsumerWidget {
  const DbViewerButton({super.key, required this.config});
  final AppConfig config;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!config.showDbViewerButton) {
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
          onTap: () {
            final navigator =
                AppRouter.rootNavigatorKey.currentState ??
                Navigator.of(context, rootNavigator: true);
            final database = ref.read(databaseProvider);
            AppLogger.debug('Opening database viewer');
            navigator.push(
              MaterialPageRoute<void>(
                builder: (context) => DriftDbViewer(database),
              ),
            );
          },
          child: const Material(
            color: Colors.orange,
            elevation: 6,
            shape: CircleBorder(),
            child: SizedBox(
              height: size,
              width: size,
              child: Icon(Icons.storage, color: Colors.white, size: 26),
            ),
          ),
        ),
      ),
    );
  }
}
