import 'package:design_system/src/components/tooltips/widgets/arrow.dart';
import 'package:design_system/src/components/tooltips/widgets/bubble.dart';
import 'package:design_system/src/components/tooltips/data/element_box.dart';
import 'package:design_system/src/components/tooltips/position_manager.dart';
import 'package:design_system/src/components/tooltips/enum/tooltip_position.dart';
import 'package:flutter/material.dart';

/// Trigger type for showing tooltips.
enum SkyTooltipTrigger {
  /// Show tooltip on tap.
  tap,

  /// Show tooltip on long press.
  longTap,

  /// Show tooltip on hover (primarily for web/desktop).
  hover,

  /// Manually control tooltip visibility.
  manual,
}

/// A tooltip widget with advanced positioning logic.
///
/// This widget provides accurate positioning with support for 12 different
/// positions including bottomEnd which is perfect for top-right corner icons.
///
/// Example:
/// ```dart
/// SkyTooltip(
///   position: TooltipPosition.bottomEnd,
///   content: Row(
///     children: [
///       CircularProgressIndicator(),
///       Text('2/5'),
///     ],
///   ),
///   child: Icon(Icons.info),
/// )
/// ```
class SkyTooltip extends StatefulWidget {
  const SkyTooltip({
    required this.child,
    required this.content,
    this.position = TooltipPosition.bottomCenter,
    this.color = const Color(0xFF2F2D2E),
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    this.distance = 8,
    this.arrowWidth = 16,
    this.arrowHeight = 8,
    this.radius = 8,
    this.trigger = SkyTooltipTrigger.longTap,
    super.key,
  });

  /// The widget that triggers the tooltip.
  final Widget child;

  /// The content to display in the tooltip.
  final Widget content;

  /// Position of the tooltip relative to the child.
  final TooltipPosition position;

  /// Background color of the tooltip and arrow.
  final Color color;

  /// Padding inside the tooltip.
  final EdgeInsets padding;

  /// Distance between tooltip and child.
  final double distance;

  /// Width of the arrow.
  final double arrowWidth;

  /// Height of the arrow.
  final double arrowHeight;

  /// Border radius of the tooltip.
  final double radius;

  /// How the tooltip should be triggered.
  final SkyTooltipTrigger trigger;

  @override
  State<SkyTooltip> createState() => _SkyTooltipState();
}

class _SkyTooltipState extends State<SkyTooltip> {
  final GlobalKey _childKey = GlobalKey();
  OverlayEntry? _overlayEntry;
  bool _isVisible = false;

  @override
  void dispose() {
    _hideTooltip();
    super.dispose();
  }

  void _showTooltip() {
    if (_isVisible) return;

    final renderBox =
        _childKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final overlay = Overlay.of(context);
    final triggerPosition = renderBox.localToGlobal(Offset.zero);
    final triggerSize = renderBox.size;
    final screenSize = MediaQuery.of(context).size;

    _overlayEntry = OverlayEntry(
      builder: (context) => _TooltipOverlay(
        triggerPosition: triggerPosition,
        triggerSize: triggerSize,
        screenSize: screenSize,
        content: widget.content,
        color: widget.color,
        padding: widget.padding,
        distance: widget.distance,
        arrowWidth: widget.arrowWidth,
        arrowHeight: widget.arrowHeight,
        radius: widget.radius,
        position: widget.position,
        onDismiss: _hideTooltip,
      ),
    );

    overlay.insert(_overlayEntry!);
    setState(() => _isVisible = true);

    // Auto-hide after 2 seconds
    Future.delayed(const Duration(seconds: 2), _hideTooltip);
  }

  void _hideTooltip() {
    if (!_isVisible) return;
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) {
      setState(() => _isVisible = false);
    }
  }

  void _handleTap() {
    if (widget.trigger == SkyTooltipTrigger.tap) {
      if (_isVisible) {
        _hideTooltip();
      } else {
        _showTooltip();
      }
    }
  }

  void _handleLongPress() {
    if (widget.trigger == SkyTooltipTrigger.longTap) {
      _showTooltip();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: _childKey,
      onTap: _handleTap,
      onLongPress: _handleLongPress,
      child: widget.child,
    );
  }
}

/// Internal overlay widget that renders the tooltip.
class _TooltipOverlay extends StatefulWidget {
  const _TooltipOverlay({
    required this.triggerPosition,
    required this.triggerSize,
    required this.screenSize,
    required this.content,
    required this.color,
    required this.padding,
    required this.distance,
    required this.arrowWidth,
    required this.arrowHeight,
    required this.radius,
    required this.position,
    required this.onDismiss,
  });

  final Offset triggerPosition;
  final Size triggerSize;
  final Size screenSize;
  final Widget content;
  final Color color;
  final EdgeInsets padding;
  final double distance;
  final double arrowWidth;
  final double arrowHeight;
  final double radius;
  final TooltipPosition position;
  final VoidCallback onDismiss;

  @override
  State<_TooltipOverlay> createState() => _TooltipOverlayState();
}

class _TooltipOverlayState extends State<_TooltipOverlay> {
  final GlobalKey _contentKey = GlobalKey();
  Size? _contentSize;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measureContent();
    });
  }

  void _measureContent() {
    final renderBox =
        _contentKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox != null && mounted) {
      setState(() {
        _contentSize = renderBox.size;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // First render: measure content off-screen
    if (_contentSize == null) {
      return Positioned(
        left: -10000,
        top: -10000,
        child: Opacity(
          opacity: 0,
          child: Material(
            color: Colors.transparent,
            child: Container(
              key: _contentKey,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.radius),
                color: widget.color,
              ),
              padding: widget.padding,
              child: widget.content,
            ),
          ),
        ),
      );
    }

    // Second render: position tooltip with measured size
    final triggerBox = ElementBox(
      w: widget.triggerSize.width,
      h: widget.triggerSize.height,
      x: widget.triggerPosition.dx,
      y: widget.triggerPosition.dy,
    );

    final arrowBox = ElementBox(w: widget.arrowWidth, h: widget.arrowHeight);

    // Use actual measured content size
    final overlayBox = ElementBox(
      w: _contentSize!.width,
      h: _contentSize!.height,
    );

    final screenBox = ElementBox(
      w: widget.screenSize.width,
      h: widget.screenSize.height,
    );

    // Calculate positions
    final positionManager = PositionManager(
      triggerBox: triggerBox,
      arrowBox: arrowBox,
      overlayBox: overlayBox,
      screenSize: screenBox,
      distance: widget.distance,
      radius: Radius.circular(widget.radius),
    );

    final tooltipDisplay = positionManager.load(
      preferredPosition: widget.position,
    );

    return GestureDetector(
      onTap: widget.onDismiss,
      behavior: HitTestBehavior.translucent,
      child: Stack(
        children: [
          // Tooltip bubble
          Positioned(
            left: tooltipDisplay.bubble.x,
            top: tooltipDisplay.bubble.y,
            child: Bubble(
              color: widget.color,
              padding: widget.padding,
              radius: tooltipDisplay.radius,
              triggerBox: triggerBox,
              child: widget.content,
            ),
          ),
          // Arrow
          Positioned(
            left: tooltipDisplay.arrow.x,
            top: tooltipDisplay.arrow.y,
            child: Arrow(
              color: widget.color,
              position: tooltipDisplay.position,
              width: widget.arrowWidth,
              height: widget.arrowHeight,
            ),
          ),
        ],
      ),
    );
  }
}
