import 'package:design_system/src/components/banners/sky_connection_banner_section.dart';
import 'package:flutter/material.dart';

/// Re-export for easy access
export 'package:design_system/src/components/banners/sky_connection_status_banner.dart';

/// Standard Scaffold component for the application.
///
/// Extends Material Scaffold with consistent styling and built-in features:
/// - SafeArea wrapper for proper screen boundaries
/// - Connection status banner that automatically shows/hides
/// - Consistent background color
/// - Optional custom AppBar
/// - Optional floating action button
/// - Optional bottom navigation bar
///
/// The connection banner automatically monitors network connectivity and
/// displays appropriate messages when connection status changes.
///
/// Example:
/// ```dart
/// SkyScaffold(
///   appBar: AppBar(title: Text('My Screen')),
///   body: Center(child: Text('Content')),
/// )
/// ```
///
/// With custom banner behavior:
/// ```dart
/// SkyScaffold(
///   appBar: AppBar(title: Text('My Screen')),
///   showConnectionBanner: false, // Disable banner
///   body: Center(child: Text('Content')),
/// )
/// ```
class SkyScaffold extends StatelessWidget {
  const SkyScaffold({
    super.key,
    this.appBar,
    this.body,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.bottomNavigationBar,
    this.drawer,
    this.endDrawer,
    this.bottomSheet,
    this.backgroundColor,
    this.resizeToAvoidBottomInset,
    this.primary = true,
    this.extendBody = false,
    this.extendBodyBehindAppBar = false,
    this.drawerScrimColor,
    this.drawerEdgeDragWidth,
    this.drawerEnableOpenDragGesture = true,
    this.endDrawerEnableOpenDragGesture = true,
    this.restorationId,
    this.showConnectionBanner = false,
    this.connectedMessage,
    this.disconnectedMessage,
  });

  /// Custom message to display when connected
  final String? connectedMessage;

  /// Custom message to display when disconnected
  final String? disconnectedMessage;

  /// App bar to display at the top of the scaffold.
  final PreferredSizeWidget? appBar;

  /// Primary content of the scaffold.
  final Widget? body;

  /// A button displayed floating above [body].
  final Widget? floatingActionButton;

  /// Responsible for determining where the [floatingActionButton] should go.
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  /// A bottom navigation bar to display at the bottom of the scaffold.
  final Widget? bottomNavigationBar;

  /// A panel displayed to the side of the [body].
  final Widget? drawer;

  /// A panel displayed to the side of the [body], opposite of [drawer].
  final Widget? endDrawer;

  /// The persistent bottom sheet to display.
  final Widget? bottomSheet;

  /// Background color of the scaffold body.
  final Color? backgroundColor;

  /// If true, the [body] and the scaffold's floating widgets should size
  /// themselves to avoid the onscreen keyboard.
  final bool? resizeToAvoidBottomInset;

  /// Whether this scaffold is being displayed at the top of the screen.
  final bool primary;

  /// Whether [body] should extend to the bottom of the screen.
  final bool extendBody;

  /// Whether [body] should extend behind the [appBar].
  final bool extendBodyBehindAppBar;

  /// Color of the scrim that shows when a drawer is open.
  final Color? drawerScrimColor;

  /// Width of the area where drag gestures can open the drawer.
  final double? drawerEdgeDragWidth;

  /// Determines if the [drawer] can be opened with a drag gesture.
  final bool drawerEnableOpenDragGesture;

  /// Determines if the [endDrawer] can be opened with a drag gesture.
  final bool endDrawerEnableOpenDragGesture;

  /// Restoration ID to save and restore the state of the [Scaffold].
  final String? restorationId;

  /// Whether to show the connection status banner.
  /// Defaults to true.
  final bool showConnectionBanner;

  @override
  Widget build(BuildContext context) {
    final scaffoldBody = showConnectionBanner && body != null
        ? Column(
            children: [
              // Connection status banner section
              SkyConnectionBannerSection(
                connectedMessage: connectedMessage,
                disconnectedMessage: disconnectedMessage,
              ),
              // Main content
              Expanded(child: body!),
            ],
          )
        : body;

    return Scaffold(
      appBar: appBar,
      body: scaffoldBody ?? const SizedBox.shrink(),
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      bottomNavigationBar: bottomNavigationBar,
      drawer: drawer,
      endDrawer: endDrawer,
      bottomSheet: bottomSheet,
      backgroundColor: backgroundColor,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      primary: primary,
      extendBody: extendBody,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      drawerScrimColor: drawerScrimColor,
      drawerEdgeDragWidth: drawerEdgeDragWidth,
      drawerEnableOpenDragGesture: drawerEnableOpenDragGesture,
      endDrawerEnableOpenDragGesture: endDrawerEnableOpenDragGesture,
      restorationId: restorationId,
    );
  }
}
