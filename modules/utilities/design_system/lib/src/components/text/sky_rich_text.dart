import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/// Configuration for a text marker that applies styling to text between markers
class SkyTextMarker {
  const SkyTextMarker({required this.marker, required this.style, this.onTap});

  /// The marker symbol to identify styled text (e.g., "**" for bold)
  final String marker;

  /// The text style to apply to text between markers
  final TextStyle style;

  /// Optional tap handler for the marked text
  final VoidCallback? onTap;
}

/// A simplified rich text widget that uses markers to style text.
///
/// Example usage:
/// ```dart
/// SkyRichText(
///   text: 'This is **bold** and this is //italic// text',
///   markers: [
///     SkyTextMarker(
///       marker: '**',
///       style: TextStyle(fontWeight: FontWeight.bold),
///     ),
///     SkyTextMarker(
///       marker: '//',
///       style: TextStyle(fontStyle: FontStyle.italic),
///     ),
///   ],
/// )
/// ```
class SkyRichText extends StatelessWidget {
  const SkyRichText({
    required this.text,
    super.key,
    this.style,
    this.markers = const [],
    this.textAlign = TextAlign.start,
    this.textDirection,
    this.softWrap = true,
    this.overflow = TextOverflow.clip,
    this.textScaler = TextScaler.noScaling,
    this.maxLines,
    this.strutStyle,
    this.locale,
    this.textWidthBasis = TextWidthBasis.parent,
  });

  /// Factory constructor with default bold and italic markers
  factory SkyRichText.withCommon({
    required String text,
    Key? key,
    TextStyle? style,
    String boldMarker = '**',
    String italicMarker = '//',
    TextStyle? boldStyle,
    TextStyle? italicStyle,
    List<SkyTextMarker> additionalMarkers = const [],
    TextAlign textAlign = TextAlign.start,
    TextDirection? textDirection,
    bool softWrap = true,
    TextOverflow overflow = TextOverflow.clip,
    TextScaler textScaler = TextScaler.noScaling,
    int? maxLines,
    StrutStyle? strutStyle,
    Locale? locale,
    TextWidthBasis textWidthBasis = TextWidthBasis.parent,
  }) {
    return SkyRichText(
      key: key,
      text: text,
      style: style,
      markers: [
        SkyTextMarker(
          marker: boldMarker,
          style: boldStyle ?? const TextStyle(fontWeight: FontWeight.bold),
        ),
        SkyTextMarker(
          marker: italicMarker,
          style: italicStyle ?? const TextStyle(fontStyle: FontStyle.italic),
        ),
        ...additionalMarkers,
      ],
      textAlign: textAlign,
      textDirection: textDirection,
      softWrap: softWrap,
      overflow: overflow,
      textScaler: textScaler,
      maxLines: maxLines,
      strutStyle: strutStyle,
      locale: locale,
      textWidthBasis: textWidthBasis,
    );
  }

  /// The text to display with markers
  final String text;

  /// The default text style
  final TextStyle? style;

  /// List of markers to apply styling
  final List<SkyTextMarker> markers;

  /// How the text should be aligned horizontally
  final TextAlign textAlign;

  /// The directionality of the text
  final TextDirection? textDirection;

  /// Whether the text should break at soft line breaks
  final bool softWrap;

  /// How visual overflow should be handled
  final TextOverflow overflow;

  /// The text scaling behavior
  final TextScaler textScaler;

  /// An optional maximum number of lines for the text to span
  final int? maxLines;

  /// {@macro flutter.painting.textPainter.strutStyle}
  final StrutStyle? strutStyle;

  /// Used to select a font when the same Unicode character can
  /// be rendered differently, depending on the locale
  final Locale? locale;

  /// {@macro flutter.widgets.text.DefaultTextStyle.textWidthBasis}
  final TextWidthBasis textWidthBasis;

  TextSpan _buildTextSpan(
    BuildContext context,
    String matchedText,
    SkyTextMarker marker,
  ) {
    // Remove the marker symbols from the text
    final cleanText = matchedText.replaceAll(marker.marker, '');

    return TextSpan(
      text: cleanText,
      style: marker.style,
      recognizer: marker.onTap != null
          ? (TapGestureRecognizer()..onTap = marker.onTap)
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (markers.isEmpty) {
      return Text(
        text,
        style: style,
        textAlign: textAlign,
        textDirection: textDirection,
        softWrap: softWrap,
        overflow: overflow,
        textScaler: textScaler,
        maxLines: maxLines,
        strutStyle: strutStyle,
        locale: locale,
        textWidthBasis: textWidthBasis,
      );
    }

    // Map to store matched text and their corresponding TextSpans
    final matchedTexts = <String, TextSpan>{};
    final patternBuffer = StringBuffer();

    // Build regex patterns for all markers
    for (final marker in markers) {
      final escapedMarker = RegExp.escape(marker.marker);
      final pattern = '$escapedMarker(.*?)$escapedMarker';

      if (patternBuffer.isNotEmpty) {
        patternBuffer.write('|');
      }
      patternBuffer.write(pattern);

      // Find all matches for this marker
      final regex = RegExp(pattern);
      final matches = regex.allMatches(text);

      for (final match in matches) {
        final fullMatch = match.group(0)!;
        matchedTexts[fullMatch] = _buildTextSpan(context, fullMatch, marker);
      }
    }

    // If no matches found, return plain text
    if (matchedTexts.isEmpty) {
      return Text(
        text,
        style: style,
        textAlign: textAlign,
        textDirection: textDirection,
        softWrap: softWrap,
        overflow: overflow,
        textScaler: textScaler,
        maxLines: maxLines,
        strutStyle: strutStyle,
        locale: locale,
        textWidthBasis: textWidthBasis,
      );
    }

    // Split the text by all marker patterns
    final combinedPattern = patternBuffer.toString();
    final regex = RegExp(combinedPattern);
    final matches = regex.allMatches(text).toList();
    final normalTexts = text.split(regex);

    // Build the final list of TextSpans
    final spans = <InlineSpan>[];
    for (var i = 0; i < normalTexts.length; i++) {
      // Add normal text
      if (normalTexts[i].isNotEmpty) {
        spans.add(TextSpan(text: normalTexts[i]));
      }

      // Add matched styled text
      if (i < matches.length) {
        final matchedText = matches[i].group(0)!;
        if (matchedTexts.containsKey(matchedText)) {
          spans.add(matchedTexts[matchedText]!);
        }
      }
    }

    return RichText(
      key: key,
      locale: locale,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      textAlign: textAlign,
      strutStyle: strutStyle,
      textDirection: textDirection,
      textWidthBasis: textWidthBasis,
      textScaler: textScaler,
      text: TextSpan(
        children: spans,
        style: style ?? DefaultTextStyle.of(context).style,
      ),
    );
  }
}
