import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/third_parties.dart';

class SkyVerticalDataTable extends StatelessWidget {
  const SkyVerticalDataTable({
    required this.rows,
    this.height,
    this.minWidth,
    this.titleWidth = 160,
    this.showBorder = true,
    this.borderRadius = 12,
    this.borderColor = AppColors.gray20,
    this.rowHeight = 48,
    this.titleBackgroundColor = AppColors.gray05,
    this.titleTextStyle,
    this.dataTextStyle,
    super.key,
  });

  final List<SkyVerticalRow> rows;

  final double? height;
  final double? minWidth;
  final double titleWidth;
  final bool showBorder;
  final double borderRadius;
  final Color borderColor;
  final double rowHeight;
  final Color titleBackgroundColor;
  final TextStyle? titleTextStyle;
  final TextStyle? dataTextStyle;

  @override
  Widget build(BuildContext context) {
    final columnCount = rows.isEmpty ? 1 : rows.first.values.length + 1;

    final double tableHeight = rows.length * rowHeight;

    return SizedBox(
      height: height ?? tableHeight,
      child: DataTable2(
        columnSpacing: 0,
        horizontalMargin: 0,
        minWidth: minWidth ?? context.screenWidth,
        dataRowHeight: rowHeight,
        headingRowHeight: 0,
        showCheckboxColumn: false,
        border: null,
        dividerThickness: 0,

        columns: List.generate(
          columnCount,
          (index) => DataColumn2(
            label: const SizedBox.shrink(),
            fixedWidth: index == 0 ? titleWidth : null,
          ),
        ),
        rows: rows.map((row) {
          return DataRow(
            cells: [
              DataCell(
                Container(
                  decoration: BoxDecoration(
                    color: titleBackgroundColor,
                    borderRadius: BorderRadius.only(
                      topLeft: row == rows.first
                          ? Radius.circular(borderRadius)
                          : Radius.zero,
                      bottomLeft: row == rows.last
                          ? Radius.circular(borderRadius)
                          : Radius.zero,
                    ),
                    border: showBorder
                        ? Border(
                            top: BorderSide(
                              width: row == rows.first ? 1 : 0.5,
                              color: borderColor,
                            ),
                            bottom: BorderSide(
                              width: row == rows.last ? 1 : 0.5,
                              color: borderColor,
                            ),
                            left: BorderSide(width: 1, color: borderColor),
                            right: BorderSide(width: 1, color: borderColor),
                          )
                        : null,
                  ),
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    row.title,
                    style:
                        titleTextStyle ??
                        context.appTypography.labelLargeSemibold,
                  ),
                ),
              ),
              ...row.values.asMap().entries.map((entry) {
                final columnIndex = entry.key;
                final cell = entry.value;

                final isLastColumn = columnIndex == row.values.length - 1;
                return DataCell(
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        top: BorderSide(
                          width: row == rows.first ? 1 : 0.5,
                          color: borderColor,
                        ),
                        bottom: BorderSide(
                          width: row == rows.last ? 1 : 0.5,
                          color: borderColor,
                        ),
                        right: BorderSide(width: 1, color: borderColor),
                      ),
                      borderRadius: BorderRadius.only(
                        topRight: row == rows.first && isLastColumn
                            ? Radius.circular(borderRadius)
                            : Radius.zero,
                        bottomRight: row == rows.last && isLastColumn
                            ? Radius.circular(borderRadius)
                            : Radius.zero,
                      ),
                    ),
                    alignment: cell.alignment,
                    padding: cell.padding,
                    child:
                        cell.child ??
                        Text(
                          cell.text ?? '',
                          style:
                              cell.textStyle ??
                              dataTextStyle ??
                              context.appTypography.bodyMediumRegular,
                        ),
                  ),
                  onTap: cell.onTap,
                );
              }),
            ],
          );
        }).toList(),
      ),
    );
  }
}
