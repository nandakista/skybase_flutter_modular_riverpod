import 'package:design_system/src/components/tables/sky_data_table.dart';
import 'package:design_system/src/theme/app_colors.dart';
import 'package:design_system/src/theme/theme_extensions.dart';
import 'package:flutter/material.dart';

/// Scrollable data table with scroll hint indicator
///
/// This wraps SkyDataTable with scroll detection and shows a hint
/// when the content is scrollable. Uses max height approach - table height
/// adapts to content up to maxHeight, then becomes scrollable.
class SkyDataTableScrollable<T> extends StatefulWidget {
  const SkyDataTableScrollable({
    required this.columns,
    required this.rows,
    required this.maxHeight,
    this.minWidth,
    this.showBorder = true,
    this.borderRadius = 12,
    this.borderColor = AppColors.gray20,
    this.headingRowHeight = 36,
    this.dataRowHeight = 48,
    this.headingRowColor = AppColors.gray05,
    this.headingTextStyle,
    this.dataTextStyle,
    this.columnSpacing = 0,
    this.horizontalMargin = 0,
    this.decoration,
    this.fixedLeftColumns = 0,
    this.fixedTopRows = 0,
    this.sortColumnIndex,
    this.sortAscending = true,
    this.empty,
    this.scrollHintText = 'Scroll untuk lihat lebih banyak',
    this.showScrollHint = true,
    this.onSelectAll,
    super.key,
  });

  final List<SkyDataTableColumn<T>> columns;
  final List<List<SkyDataTableCell>> rows;

  /// Maximum height for the table. When content exceeds this, table becomes scrollable.
  final double maxHeight;

  final double? minWidth;
  final bool showBorder;
  final double borderRadius;
  final Color borderColor;
  final double headingRowHeight;
  final double dataRowHeight;
  final Color headingRowColor;
  final TextStyle? headingTextStyle;
  final TextStyle? dataTextStyle;
  final double columnSpacing;
  final double horizontalMargin;
  final BoxDecoration? decoration;
  final int fixedLeftColumns;
  final int fixedTopRows;
  final int? sortColumnIndex;
  final bool sortAscending;
  final Widget? empty;
  final String scrollHintText;
  final bool showScrollHint;
  final void Function(bool?)? onSelectAll;

  @override
  State<SkyDataTableScrollable<T>> createState() =>
      _SkyDataTableScrollableState<T>();
}

class _SkyDataTableScrollableState<T> extends State<SkyDataTableScrollable<T>> {
  late ScrollController _scrollController;
  bool _showScrollHint = false;
  bool _isScrolledToEnd = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);

    // Check if content is scrollable after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkIfScrollable();
    });
  }

  @override
  void didUpdateWidget(SkyDataTableScrollable<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.rows.length != widget.rows.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkIfScrollable();
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Calculate total content height based on rows
  double get _contentHeight {
    return widget.headingRowHeight +
        (widget.rows.length * widget.dataRowHeight);
  }

  /// Get actual table height (min of content height and max height)
  double get _tableHeight {
    return _contentHeight < widget.maxHeight
        ? _contentHeight
        : widget.maxHeight;
  }

  void _checkIfScrollable() {
    if (!mounted || !widget.showScrollHint) return;

    // Show hint if content exceeds max height
    setState(() {
      _showScrollHint = _contentHeight > widget.maxHeight;
      _isScrolledToEnd = false;
    });
  }

  void _onScroll() {
    if (!mounted || !widget.showScrollHint) return;

    // Check if scrolled to bottom
    final isAtEnd =
        _scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 10;

    if (isAtEnd != _isScrolledToEnd) {
      setState(() {
        _isScrolledToEnd = isAtEnd;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SkyDataTable<T>(
          columns: widget.columns,
          rows: widget.rows,
          height: _tableHeight,
          minWidth: widget.minWidth,
          showBorder: widget.showBorder,
          borderRadius: widget.borderRadius,
          borderColor: widget.borderColor,
          headingRowHeight: widget.headingRowHeight,
          dataRowHeight: widget.dataRowHeight,
          headingRowColor: widget.headingRowColor,
          headingTextStyle: widget.headingTextStyle,
          dataTextStyle: widget.dataTextStyle,
          columnSpacing: widget.columnSpacing,
          horizontalMargin: widget.horizontalMargin,
          decoration: widget.decoration,
          fixedLeftColumns: widget.fixedLeftColumns,
          fixedTopRows: widget.fixedTopRows,
          sortColumnIndex: widget.sortColumnIndex,
          sortAscending: widget.sortAscending,
          empty: widget.empty,
          scrollController: _scrollController,
          onSelectAll: widget.onSelectAll,
        ),
        if (_showScrollHint && !_isScrolledToEnd) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.keyboard_arrow_down,
                  size: 16,
                  color: context.appColors.textColor40,
                ),
                const SizedBox(width: 4),
                Text(
                  widget.scrollHintText,
                  style: context.appTypography.labelMediumRegular.withColor(
                    context.appColors.textColor40,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
