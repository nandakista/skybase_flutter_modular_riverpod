import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/third_parties.dart';

/// Configuration for table column definition
class SkyDataTableColumn<T> {
  const SkyDataTableColumn({
    required this.label,
    this.size = ColumnSize.M,
    this.numeric = false,
    this.minWidth = 50,
    this.fixWidth,
    this.headerBuilder,
    this.headerPadding = const EdgeInsets.symmetric(
      horizontal: 8,
      vertical: 11,
    ),
    this.headerTextStyle,
    this.headerAlignment,
    this.onSort,
  });

  /// Column label (plain text or use headerBuilder for custom widget)
  final String label;

  /// Column size (S, M, L or custom)
  final ColumnSize size;

  /// Whether this column contains numeric data
  final bool numeric;

  /// Custom header widget builder (overrides label)
  final Widget Function(BuildContext context)? headerBuilder;

  /// Padding for header cell
  final EdgeInsets headerPadding;

  /// Custom header text style (overrides default)
  final TextStyle? headerTextStyle;

  /// Header text alignment
  final TextAlign? headerAlignment;

  /// Sort callback - if provided, makes column sortable
  final VoidCallback? onSort;

  /// Minimum width for column
  final double? minWidth;

  /// Fixed width for column
  final double? fixWidth;
}

/// Configuration for table cell
class SkyDataTableCell {
  const SkyDataTableCell({
    this.child,
    this.text,
    this.backgroundColor,
    this.textColor,
    this.textStyle,
    this.alignment = Alignment.centerLeft,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    this.onTap,
  }) : assert(
         child != null || text != null,
         'Either child or text must be provided',
       );

  /// Custom cell widget (takes precedence over text)
  final Widget? child;

  /// Cell text (used if child is null)
  final String? text;

  /// Cell background color
  final Color? backgroundColor;

  /// Text color (only applies if using text)
  final Color? textColor;

  /// Custom text style (only applies if using text)
  final TextStyle? textStyle;

  /// Cell content alignment
  final Alignment alignment;

  /// Cell padding
  final EdgeInsets padding;

  /// On tap callback
  final VoidCallback? onTap;
}

/// Reusable data table component with design system styling
///
/// Example usage:
/// ```dart
/// SkyDataTable<User>(
///   columns: [
///     SkyDataTableColumn(
///       label: 'Name',
///       size: ColumnSize.L,
///     ),
///     SkyDataTableColumn(
///       label: 'Email',
///       size: ColumnSize.L,
///     ),
///     SkyDataTableColumn(
///       label: 'Age',
///       numeric: true,
///     ),
///   ],
///   rows: users.map((user) => [
///     SkyDataTableCell(text: user.name),
///     SkyDataTableCell(text: user.email),
///     SkyDataTableCell(
///       text: '${user.age}',
///       alignment: Alignment.center,
///     ),
///   ]).toList(),
/// )
/// ```
class SkyDataTable<T> extends StatelessWidget {
  const SkyDataTable({
    required this.columns,
    required this.rows,
    this.height,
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
    this.onSelectAll,
    this.sortColumnIndex,
    this.sortAscending = true,
    this.empty,
    this.scrollController,
    super.key,
  });

  /// Column definitions
  final List<SkyDataTableColumn<T>> columns;

  /// Row data - each row is a list of cells matching columns length
  final List<List<SkyDataTableCell>> rows;

  /// Fixed table height (if null, calculated based on content)
  final double? height;

  /// Minimum width for horizontal scrolling
  final double? minWidth;

  /// Whether to show table borders
  final bool showBorder;

  /// Border radius for table container
  final double borderRadius;

  /// Border color
  final Color borderColor;

  /// Header row height
  final double headingRowHeight;

  /// Data row height
  final double dataRowHeight;

  /// Header row background color
  final Color headingRowColor;

  /// Default heading text style (can be overridden per column)
  final TextStyle? headingTextStyle;

  /// Default data text style (can be overridden per cell)
  final TextStyle? dataTextStyle;

  /// Space between columns
  final double columnSpacing;

  /// Horizontal margin
  final double horizontalMargin;

  /// Custom container decoration
  final BoxDecoration? decoration;

  /// Number of fixed left columns
  final int fixedLeftColumns;

  /// Number of fixed top rows (header)
  final int fixedTopRows;

  /// Select all callback
  final void Function(bool?)? onSelectAll;

  /// Current sort column index
  final int? sortColumnIndex;

  /// Sort direction
  final bool sortAscending;

  /// Widget to show when table is empty
  final Widget? empty;

  /// Scroll controller
  final ScrollController? scrollController;

  /// Calculate dynamic height based on content
  double get _calculatedHeight {
    final rowCount = rows.length;
    return headingRowHeight + (rowCount * dataRowHeight);
  }

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty && empty != null) {
      return empty!;
    }

    return ScrollConfiguration(
      behavior: const ScrollBehavior().copyWith(
        physics: const ClampingScrollPhysics(),
      ),
      child: Container(
        clipBehavior: Clip.antiAlias,
        height: height ?? _calculatedHeight,
        decoration:
            decoration ??
            BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              border: showBorder
                  ? Border(bottom: BorderSide(width: 1, color: borderColor))
                  : null,
            ),
        child: DataTable2(
          scrollController: scrollController,
          columnSpacing: columnSpacing,
          isHorizontalScrollBarVisible: false,
          isVerticalScrollBarVisible: false,
          horizontalMargin: horizontalMargin,
          headingTextStyle:
              headingTextStyle ??
              context.appTypography.labelMediumSemibold.withColor(
                context.appColors.textColor60,
              ),
          dataTextStyle:
              dataTextStyle ??
              context.appTypography.bodyMediumRegular.withColor(
                context.appColors.textColor90,
              ),
          headingRowColor: WidgetStateProperty.all(headingRowColor),
          minWidth: minWidth ?? context.screenWidth,
          headingRowHeight: headingRowHeight,
          dataRowHeight: dataRowHeight,
          fixedLeftColumns: fixedLeftColumns,
          fixedTopRows: fixedTopRows,
          sortColumnIndex: sortColumnIndex,
          sortAscending: sortAscending,
          // border: showBorder
          //     ? TableBorder.all(
          //         color: borderColor,
          //         borderRadius: BorderRadius.circular(borderRadius),
          //       )
          //     : null,
          columns: _buildColumns(context),
          rows: _buildRows(context),
          empty: empty ?? const SizedBox.shrink(),
        ),
      ),
    );
  }

  List<DataColumn2> _buildColumns(BuildContext context) {
    return columns.asMap().entries.map((entry) {
      final columnIndex = entry.key;
      final column = entry.value;

      final bool isFirstColumn = columnIndex == 0;
      final bool isLastColumn = columnIndex == columns.length - 1;

      return DataColumn2(
        label: Container(
          decoration: BoxDecoration(
            color: headingRowColor,
            borderRadius: BorderRadius.only(
              topLeft: isFirstColumn
                  ? Radius.circular(borderRadius)
                  : Radius.zero,
              topRight: isLastColumn
                  ? Radius.circular(borderRadius)
                  : Radius.zero,
            ),
          ),
          child: column.headerBuilder != null
              ? column.headerBuilder!(context)
              : Padding(
                  padding: column.headerPadding,
                  child: Text(
                    column.label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style:
                        headingTextStyle ??
                        column.headerTextStyle ??
                        context.appTypography.labelMediumSemibold.withColor(
                          context.appColors.textColor60,
                        ),
                    textAlign: column.headerAlignment ?? TextAlign.left,
                  ),
                ),
        ),
        size: column.size,
        minWidth: column.minWidth,
        fixedWidth: column.fixWidth,
        isResizable: true,
        numeric: column.numeric,
        onSort: column.onSort != null
            ? (columnIndex, ascending) => column.onSort!()
            : null,
      );
    }).toList();
  }

  List<DataRow> _buildRows(BuildContext context) {
    return rows.asMap().entries.map((rowEntry) {
      final rowIndex = rowEntry.key;
      final rowCells = rowEntry.value;

      return DataRow(
        cells: rowCells.asMap().entries.map((cellEntry) {
          final colIndex = cellEntry.key;
          final cell = cellEntry.value;

          final bool isBottomLeft =
              rowIndex == rows.length - 1 && colIndex == 0;
          final bool isBottomRight =
              rowIndex == rows.length - 1 && colIndex == columns.length - 1;

          final bool isFirstRow = rowIndex == 0;
          final bool isFirstColumn = colIndex == 0;

          return DataCell(
            Container(
              alignment: cell.alignment,
              padding: cell.padding,
              decoration: BoxDecoration(
                color: cell.backgroundColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: isBottomLeft
                      ? Radius.circular(borderRadius)
                      : Radius.zero,
                  bottomRight: isBottomRight
                      ? Radius.circular(borderRadius)
                      : Radius.zero,
                ),
                border: showBorder
                    ? Border(
                        top: isFirstRow
                            ? BorderSide(width: 1, color: borderColor)
                            : BorderSide.none,
                        left: isFirstColumn
                            ? BorderSide(width: 1, color: borderColor)
                            : BorderSide.none,
                        right: BorderSide(width: 1, color: borderColor),
                      )
                    : null,
              ),
              child: cell.child ?? Text(cell.text ?? ''),
            ),
            onTap: cell.onTap,
          );
        }).toList(),
      );
    }).toList();
  }
}
