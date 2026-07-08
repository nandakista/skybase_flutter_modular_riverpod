# SkyTooltip Widget

A fully customizable, reusable tooltip widget for the QCSHARP design system.

## Overview

The `SkyTooltip` widget provides a flexible way to display contextual information with support for:
- Multiple positions (top, bottom, left, right)
- Customizable content (any widget)
- Pre-built content helpers
- Interactive triggers (tap, long press, hover)
- Full design system integration

## Components

### 1. SkyTooltip
The main tooltip widget that displays content with an optional arrow.

```dart
SkyTooltip(
  position: SkyTooltipPosition.top,
  content: SkyTooltipContent.text('Tooltip message'),
)
```

#### Properties

| Property | Type                  | Default | Description |
|----------|-----------------------|---------|-------------|
| `content` | `Widget`              | required | The content to display inside the tooltip |
| `position` | `SkyTooltipPosition`  | `top` | Position relative to target (top, bottom, left, right) |
| `backgroundColor` | `Color?`              | `neutral80` | Background color of the tooltip |
| `borderRadius` | `double`              | `8` | Border radius of the tooltip container |
| `padding` | `EdgeInsets`          | `(12, 8)` | Padding inside the tooltip |
| `elevation` | `double`              | `4` | Shadow elevation |
| `showArrow` | `bool`                | `true` | Whether to show the arrow |
| `arrowSize` | `SkyTooltipArrowSize` | `medium` | Size of the arrow (small, medium, large) |
| `arrowOffset` | `double`              | `0` | Offset of the arrow from center |
| `maxWidth` | `double?`             | `null` | Maximum width constraint |

### 2. SkyTooltipContent
Helper widget for creating common tooltip content layouts.

#### Constructors

**Icon + Text** (matches design reference)
```dart
SkyTooltipContent.iconText(
  icon: Icon(Icons.circle, size: 24, color: Colors.grey),
  text: '0/4',
  spacing: 8, // optional
  textStyle: customStyle, // optional
)
```

**Text Only**
```dart
SkyTooltipContent.text(
  'Simple tooltip message',
  textStyle: customStyle, // optional
  textAlign: TextAlign.center, // optional
  maxLines: 2, // optional
)
```

**Detailed (Icon + Title + Description)**
```dart
SkyTooltipContent.detailed(
  icon: Icon(Icons.info), // optional
  title: 'Information',
  description: 'Detailed description text', // optional
  spacing: 8, // optional
  titleStyle: customStyle, // optional
  descriptionStyle: customStyle, // optional
)
```

**Custom**
```dart
SkyTooltipContent.custom(
  child: YourCustomWidget(),
)
```

### 3. SkyTooltipWrapper
Wrapper widget for showing tooltips interactively.

```dart
SkyTooltipWrapper(
  trigger: SkyTooltipTrigger.tap,
  tooltip: SkyTooltip(
    content: SkyTooltipContent.text('Help text'),
  ),
  child: Icon(Icons.help_outline),
)
```

#### Properties

| Property | Type                  | Default | Description |
|----------|-----------------------|---------|-------------|
| `child` | `Widget`              | required | Widget that triggers the tooltip |
| `tooltip` | `SkyTooltip`          | required | The tooltip to display |
| `trigger` | `SkyTooltipTrigger`   | `longPress` | How to trigger (tap, longPress, hover, manual) |
| `showDuration` | `Duration`            | `200ms` | Show animation duration |
| `hideDuration` | `Duration`            | `100ms` | Hide animation duration |
| `waitDuration` | `Duration`            | `2s` | Auto-hide delay (0 = no auto-hide) |
| `showTooltip` | `bool`                | `false` | Manual control (when trigger is manual) |
| `onVisibilityChanged` | `ValueChanged<bool>?` | `null` | Callback when visibility changes |

## Usage Examples

### Basic Tooltip

```dart
SkyTooltip(
  position: SkyTooltipPosition.top,
  content: SkyTooltipContent.text('This is a tooltip'),
)
```

### Icon + Text (Design Reference)

```dart
SkyTooltip(
  position: SkyTooltipPosition.top,
  content: SkyTooltipContent.iconText(
    icon: Icon(Icons.circle, size: 24, color: Colors.grey),
    text: '0/4',
  ),
)
```

### Custom Styling

```dart
SkyTooltip(
  position: SkyTooltipPosition.bottom,
  backgroundColor: context.appColors.bgBrandPrimary,
  borderRadius: 12,
  padding: EdgeInsets.all(16),
  elevation: 8,
  arrowSize: SkyTooltipArrowSize.large,
  content: SkyTooltipContent.text('Custom styled tooltip'),
)
```

### Interactive Tooltip (Tap)

```dart
SkyTooltipWrapper(
  trigger: SkyTooltipTrigger.tap,
  tooltip: SkyTooltip(
    position: SkyTooltipPosition.top,
    content: SkyTooltipContent.text('Tap to toggle'),
  ),
  child: Icon(Icons.info_outline),
)
```

### Interactive Tooltip (Long Press)

```dart
SkyTooltipWrapper(
  trigger: SkyTooltipTrigger.longPress,
  tooltip: SkyTooltip(
    content: SkyTooltipContent.detailed(
      icon: Icon(Icons.help_outline),
      title: 'Help',
      description: 'Long press to see this tooltip',
    ),
  ),
  child: Text('Long press me'),
)
```

### Interactive Tooltip (Hover - Web/Desktop)

```dart
SkyTooltipWrapper(
  trigger: SkyTooltipTrigger.hover,
  tooltip: SkyTooltip(
    content: SkyTooltipContent.text('Hover tooltip'),
  ),
  child: Container(
    padding: EdgeInsets.all(8),
    child: Text('Hover over me'),
  ),
)
```

### Manual Control

```dart
class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  bool _showTooltip = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SkyTooltipWrapper(
          trigger: SkyTooltipTrigger.manual,
          showTooltip: _showTooltip,
          tooltip: SkyTooltip(
            content: SkyTooltipContent.text('Manually controlled'),
          ),
          child: Container(
            padding: EdgeInsets.all(16),
            child: Text('Target widget'),
          ),
        ),
        SkyButton.primary(
          text: 'Toggle Tooltip',
          onPressed: () => setState(() => _showTooltip = !_showTooltip),
        ),
      ],
    );
  }
}
```

### Without Arrow

```dart
SkyTooltip(
  showArrow: false,
  content: SkyTooltipContent.text('No arrow tooltip'),
)
```

### Custom Content

```dart
SkyTooltip(
  position: SkyTooltipPosition.right,
  maxWidth: 200,
  content: SkyTooltipContent.custom(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Custom Layout', style: context.appTypography.bodyMediumBold),
        SizedBox(height: 4),
        Text('Any widget can go here', style: context.appTypography.labelLargeRegular),
        SizedBox(height: 8),
        SkyButton.secondary(
          text: 'Action',
          size: SkyButtonSize.small,
          onPressed: () {},
        ),
      ],
    ),
  ),
)
```

## Design System Integration

### Colors
All tooltips use `context.appColors` for consistent theming:
- Default background: `context.appColors.neutral80`
- Default text: `context.appColors.textWhite`
- Custom colors: Any color from `AppColors`

### Typography
All text uses `context.appTypography`:
- Icon+Text: `h4Bold`
- Text only: `bodySmallRegular`
- Detailed title: `bodySmallBold`
- Detailed description: `bodySmallRegular`

### Spacing
- Default padding: `EdgeInsets.symmetric(horizontal: 12, vertical: 8)`
- Default border radius: `8`
- Arrow sizes:
  - Small: 12×6
  - Medium: 16×8
  - Large: 20×10

## Enums

### SkyTooltipPosition
```dart
enum SkyTooltipPosition {
  top,    // Tooltip above target, arrow points down
  bottom, // Tooltip below target, arrow points up
  left,   // Tooltip left of target, arrow points right
  right,  // Tooltip right of target, arrow points left
}
```

### SkyTooltipArrowSize
```dart
enum SkyTooltipArrowSize {
  small(width: 12, height: 6),
  medium(width: 16, height: 8),
  large(width: 20, height: 10),
}
```

### SkyTooltipTrigger
```dart
enum SkyTooltipTrigger {
  tap,       // Show on tap
  longPress, // Show on long press
  hover,     // Show on hover (web/desktop)
  manual,    // Manual control via showTooltip property
}
```

## Best Practices

1. **Use semantic colors**: Always use `context.appColors` instead of hardcoded colors
2. **Use design system typography**: Use `context.appTypography` for consistent text styles
3. **Choose appropriate triggers**: 
   - Use `tap` for toggleable tooltips
   - Use `longPress` for help/info tooltips
   - Use `hover` for web/desktop experiences
   - Use `manual` for programmatic control
4. **Keep content concise**: Tooltips should be brief and informative
5. **Consider position**: Choose tooltip position based on available space
6. **Use pre-built content**: Leverage `SkyTooltipContent` helpers for consistency

## Accessibility

- Tooltips support semantic labels through their content
- Interactive tooltips respond to touch, mouse, and keyboard events
- Animations are smooth and respect system preferences
- Color contrast follows design system guidelines

## Example Screen

See `tooltip_example_screen.dart` for a comprehensive demonstration of all tooltip features and variations.

## Migration from Flutter Tooltip

If migrating from Flutter's built-in `Tooltip` widget:

**Before:**
```dart
Tooltip(
  message: 'Help text',
  child: Icon(Icons.help),
)
```

**After:**
```dart
SkyTooltipWrapper(
  trigger: SkyTooltipTrigger.longPress,
  tooltip: SkyTooltip(
    content: SkyTooltipContent.text('Help text'),
  ),
  child: Icon(Icons.help),
)
```

## Files

- `sky_tooltip.dart` - Main tooltip widget
- `sky_tooltip_content.dart` - Pre-built content helpers
- `sky_tooltip_wrapper.dart` - Interactive wrapper
- `sky_tooltip_arrow_painter.dart` - Arrow rendering
- `tooltip_example_screen.dart` - Example implementations
- `README_sky_tooltip.md` - This documentation
