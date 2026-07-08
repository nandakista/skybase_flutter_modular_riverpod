import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/ui.dart';

/// Example usage of SkyDataTable component
///
/// This file demonstrates various use cases of the reusable data table.
class SkyDataTableExamples {
  // Example 1: Simple table with text cells
  static Widget simpleTable(BuildContext context) {
    return const SkyDataTable<Map<String, dynamic>>(
      columns: [
        SkyDataTableColumn(label: 'Name', size: ColumnSize.L),
        SkyDataTableColumn(label: 'Email', size: ColumnSize.L),
        SkyDataTableColumn(label: 'Age', numeric: true),
      ],
      rows: [
        [
          SkyDataTableCell(text: 'John Doe'),
          SkyDataTableCell(text: 'john@example.com'),
          SkyDataTableCell(text: '25', alignment: Alignment.center),
        ],
        [
          SkyDataTableCell(text: 'Jane Smith'),
          SkyDataTableCell(text: 'jane@example.com'),
          SkyDataTableCell(text: '30', alignment: Alignment.center),
        ],
      ],
    );
  }

  // Example 2: Table with custom styling and colors
  static Widget styledTable(BuildContext context) {
    return const SkyDataTable<Map<String, dynamic>>(
      columns: [
        SkyDataTableColumn(label: 'Status', size: ColumnSize.M),
        SkyDataTableColumn(label: 'Value'),
        SkyDataTableColumn(label: 'Description', size: ColumnSize.L),
      ],
      rows: [
        [
          SkyDataTableCell(
            text: 'Success',
            backgroundColor: AppColors.successSurface,
            textColor: AppColors.success,
            alignment: Alignment.center,
          ),
          SkyDataTableCell(text: '100'),
          SkyDataTableCell(text: 'Operation completed'),
        ],
        [
          SkyDataTableCell(
            text: 'Warning',
            backgroundColor: AppColors.warningSurface,
            textColor: AppColors.warning,
            alignment: Alignment.center,
          ),
          SkyDataTableCell(text: '75'),
          SkyDataTableCell(text: 'Needs attention'),
        ],
        [
          SkyDataTableCell(
            text: 'Error',
            backgroundColor: AppColors.errorSurface,
            textColor: AppColors.error,
            alignment: Alignment.center,
          ),
          SkyDataTableCell(text: '0'),
          SkyDataTableCell(text: 'Operation failed'),
        ],
      ],
    );
  }

  // Example 3: Table with custom header widgets
  static Widget customHeaderTable(BuildContext context) {
    return SkyDataTable<Map<String, dynamic>>(
      columns: [
        SkyDataTableColumn<Map<String, dynamic>>(
          label: 'Sample ID',
          size: ColumnSize.L,
          headerBuilder: (context) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Sample ID',
                  style: context.appTypography.labelMediumSemibold.withColor(
                    context.appColors.textColor60,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_upward,
                  size: 16,
                  color: context.appColors.textColor60,
                ),
              ],
            ),
          ),
        ),
        const SkyDataTableColumn(label: 'Type'),
        const SkyDataTableColumn(label: 'Result'),
      ],
      rows: const [
        [
          SkyDataTableCell(text: 'S001'),
          SkyDataTableCell(text: 'Water'),
          SkyDataTableCell(text: 'Normal'),
        ],
        [
          SkyDataTableCell(text: 'S002'),
          SkyDataTableCell(text: 'Feed'),
          SkyDataTableCell(text: 'Above Normal'),
        ],
      ],
    );
  }

  // Example 4: Table with custom cell widgets
  static Widget customCellTable(BuildContext context) {
    return SkyDataTable<Map<String, dynamic>>(
      columns: const [
        SkyDataTableColumn(label: 'Product'),
        SkyDataTableColumn(label: 'Status'),
        SkyDataTableColumn(label: 'Actions'),
      ],
      rows: [
        [
          const SkyDataTableCell(text: 'Product A'),
          SkyDataTableCell(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.successSurface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Active',
                style: context.appTypography.labelMediumSemibold.withColor(
                  AppColors.success,
                ),
              ),
            ),
            alignment: Alignment.center,
          ),
          SkyDataTableCell(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, size: 18),
                  onPressed: () {},
                  color: AppColors.gray60,
                ),
                IconButton(
                  icon: const Icon(Icons.delete, size: 18),
                  onPressed: () {},
                  color: AppColors.error,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // Example 5: Table with fixed height and scrolling
  static Widget scrollableTable(BuildContext context) {
    return SkyDataTable<Map<String, dynamic>>(
      height: 300,
      columns: const [
        SkyDataTableColumn(label: 'ID'),
        SkyDataTableColumn(label: 'Name', size: ColumnSize.L),
        SkyDataTableColumn(label: 'Value'),
      ],
      rows: List.generate(
        20,
        (index) => [
          SkyDataTableCell(text: 'ID-${index + 1}'),
          SkyDataTableCell(text: 'Item ${index + 1}'),
          SkyDataTableCell(text: '${(index + 1) * 10}'),
        ],
      ),
    );
  }

  // Example 6: Table with no border
  static Widget noBorderTable(BuildContext context) {
    return const SkyDataTable<Map<String, dynamic>>(
      showBorder: false,
      columns: [
        SkyDataTableColumn(label: 'Column 1'),
        SkyDataTableColumn(label: 'Column 2'),
        SkyDataTableColumn(label: 'Column 3'),
      ],
      rows: [
        [
          SkyDataTableCell(text: 'Data 1'),
          SkyDataTableCell(text: 'Data 2'),
          SkyDataTableCell(text: 'Data 3'),
        ],
      ],
    );
  }

  // Example 7: Empty table with custom empty state
  static Widget emptyTable(BuildContext context) {
    return SkyDataTable<Map<String, dynamic>>(
      columns: const [
        SkyDataTableColumn(label: 'Name'),
        SkyDataTableColumn(label: 'Email'),
        SkyDataTableColumn(label: 'Status'),
      ],
      rows: const [],
      empty: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.inbox, size: 48, color: context.appColors.textColor40),
              const SizedBox(height: 16),
              Text(
                'No data available',
                style: TextStyle(fontSize: 16, color: context.appColors.textColor60),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Example 8: Table with no border
  static Widget fixedColumnRowTable(BuildContext context) {
    return SkyDataTable<Map<String, dynamic>>(
      height: 300,
      showBorder: true,
      fixedTopRows: 1,
      fixedLeftColumns: 1,
      columns: const [
        SkyDataTableColumn(label: 'ID'),
        SkyDataTableColumn(label: 'Name', size: ColumnSize.L),
        SkyDataTableColumn(label: 'Value', size: ColumnSize.L),
        SkyDataTableColumn(label: 'Code', size: ColumnSize.L),
      ],
      rows: List.generate(
        20,
        (index) => [
          SkyDataTableCell(text: 'ID-${index + 1}'),
          SkyDataTableCell(text: 'Item ${index + 1}'),
          SkyDataTableCell(text: '${(index + 1) * 10}'),
          SkyDataTableCell(text: 'Code ${(index + 1)}'),
        ],
      ),
    );
  }

  static Widget verticalTable(BuildContext context) {
    return SkyVerticalDataTable(
      // height: 300,
      // minWidth: MediaQuery.sizeOf(context).width - 32,
      showBorder: true,
      borderRadius: 12,
      rows: List.generate(
        3,
        (index) => SkyVerticalRow(
          title: 'Data ID-${index + 1}',
          values: [
            SkyDataTableCell(text: 'Value-${index + 1}'),
            SkyDataTableCell(text: 'Item ${index + 1}'),
            SkyDataTableCell(text: '${(index + 1) * 10}'),
            SkyDataTableCell(text: 'Code ${(index + 1)}'),
          ],
        ),
      ),
    );
  }
}
