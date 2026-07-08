/// Shared asset package for QCSHARP application
///
/// Provides type-safe access to:
/// - **Icons**: SVG icons (outline, solid, general variants)
/// - **Images**: App images (splash, illustrations, etc.)
/// - **Fonts**: Open Sans font family
/// - **Mock Data**: JSON files for development/testing
///
/// ## Usage
///
/// ```dart
/// import 'package:resources/resources.dart';
///
/// // Use icons
/// SvgPicture.asset(Assets.icons.outline.home)
/// SvgPicture.asset(Assets.icons.solid.home)
/// SvgPicture.asset(Assets.icons.general.logo)
///
/// // Use images
/// Image.asset(Assets.images.splash)
/// Image.asset(Assets.images.calculator)
///
/// // Use fonts (automatically available)
/// Text('Hello', style: TextStyle(fontFamily: 'Open Sans'))
///
/// // Use mock data
/// final json = await rootBundle.loadString(Assets.mockData.basic.getFarms);
/// ```
library resources;

// Export generated assets
export 'gen/assets.gen.dart';
