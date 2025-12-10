import 'package:flutter/material.dart';
import '../models/table_model.dart';
import 'table_row_widget.dart';

class TableGridWidget extends StatelessWidget {
  final List<TableModel> tables;
  final int? draggedTableIndex;
  final int? targetTableIndex;
  final int? selectedTableIndex;
  final ValueChanged<int> onTableTap;
  final ValueChanged<int>? onTableLongPress;
  final ValueChanged<int> onDragStarted;
  final ValueChanged<int> onDragEnd;
  final ValueChanged<int> onWillAccept;
  final VoidCallback onLeave;
  final ValueChanged<int> onAccept;
  final ValueChanged<int>? onCloseIconTap;

  // Layout constants
  static const double leftPadding = 12.0;
  static const double rightPadding = 12.0;
  static const double spacing = 25.0;
  static const int columnsPerRow = 4;
  static const double tableHeight = 160.0;
  static const double rowSpacing = 20.0;
  static const int placeholderIndex = -1;
  static const int mergedMarkerIndex = -2;

  const TableGridWidget({
    super.key,
    required this.tables,
    this.draggedTableIndex,
    this.targetTableIndex,
    this.selectedTableIndex,
    required this.onTableTap,
    this.onTableLongPress,
    required this.onDragStarted,
    required this.onDragEnd,
    required this.onWillAccept,
    required this.onLeave,
    required this.onAccept,
    this.onCloseIconTap,
  });

  List<int> _getVisibleTableIndices() {
    final List<int> visibleIndices = [];
    for (int i = 0; i < tables.length; i++) {
      if (!tables[i].isHidden) {
        visibleIndices.add(i);
      }
    }
    return visibleIndices;
  }

  int _getSlotsNeeded(int tableIndex) {
    return tables[tableIndex].isMerged ? 2 : 1;
  }

  List<List<int>> _organizeTablesIntoRows(List<int> visibleIndices) {
    final List<List<int>> rows = [];
    List<int> currentRow = [];
    int currentRowSlots = 0;

    for (int tableIndex in visibleIndices) {
      final slotsNeeded = _getSlotsNeeded(tableIndex);

      if (currentRowSlots + slotsNeeded > columnsPerRow) {
        while (currentRowSlots < columnsPerRow) {
          currentRow.add(placeholderIndex);
          currentRowSlots++;
        }
        rows.add(currentRow);
        currentRow = [tableIndex];
        currentRowSlots = slotsNeeded;
      } else {
        currentRow.add(tableIndex);
        currentRowSlots += slotsNeeded;
      }
    }

    if (currentRow.isNotEmpty) {
      rows.add(currentRow);
    }

    return rows;
  }

  int _calculateRowSlots(List<int> row) {
    int slots = 0;
    for (int item in row) {
      if (item != placeholderIndex && item != mergedMarkerIndex) {
        slots += _getSlotsNeeded(item);
      }
    }
    return slots;
  }

  void _fillGapsInRows(List<List<int>> rows) {
    if (rows.length <= 1) return;

    final List<int> bottomRowTables = [];
    if (rows.isNotEmpty) {
      final lastRow = rows.last;
      for (int item in lastRow) {
        if (item != placeholderIndex) {
          bottomRowTables.add(item);
        }
      }
    }

    if (bottomRowTables.isEmpty) return;

    for (int rowIdx = 0;
        rowIdx < rows.length - 1 && bottomRowTables.isNotEmpty;
        rowIdx++) {
      final row = rows[rowIdx];
      int currentSlots = _calculateRowSlots(row);

      for (int pos = 0; pos < row.length && bottomRowTables.isNotEmpty; pos++) {
        if (row[pos] == placeholderIndex) {
          final tableToMove = bottomRowTables[0];
          final slotsNeeded = _getSlotsNeeded(tableToMove);

          if (currentSlots + slotsNeeded <= columnsPerRow) {
            if (slotsNeeded == 2) {
              if (pos < row.length - 1 && row[pos + 1] == placeholderIndex) {
                row[pos] = tableToMove;
                row[pos + 1] = mergedMarkerIndex;
                bottomRowTables.removeAt(0);
                currentSlots += 2;
              }
            } else {
              row[pos] = tableToMove;
              bottomRowTables.removeAt(0);
              currentSlots += 1;
            }
          }
        }
      }
    }

    if (bottomRowTables.isEmpty) {
      rows.removeLast();
    } else {
      rows[rows.length - 1] = bottomRowTables;
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = leftPadding + rightPadding;
        final availableWidth = constraints.maxWidth - horizontalPadding;
        final regularWidth =
            (availableWidth - (spacing * (columnsPerRow - 1))) / columnsPerRow;
        final mergedWidth = (regularWidth * 2) + spacing;

        final visibleIndices = _getVisibleTableIndices();
        final rows = _organizeTablesIntoRows(visibleIndices);
        _fillGapsInRows(rows);

        final targetIndices = <int, bool>{};
        if (targetTableIndex != null) {
          targetIndices[targetTableIndex!] = true;
        }

        final selectedIndices = <int, bool>{};
        if (selectedTableIndex != null) {
          selectedIndices[selectedTableIndex!] = true;
        }

        return ListView.builder(
          itemCount: rows.length,
          itemBuilder: (context, rowIndex) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: rowIndex < rows.length - 1 ? rowSpacing : 0,
              ),
              child: TableRowWidget(
                row: rows[rowIndex],
                tables: tables,
                regularWidth: regularWidth,
                mergedWidth: mergedWidth,
                spacing: spacing,
                leftPadding: leftPadding,
                rightPadding: rightPadding,
                tableHeight: tableHeight,
                placeholderIndex: placeholderIndex,
                mergedMarkerIndex: mergedMarkerIndex,
                targetIndices: targetIndices,
                selectedIndices: selectedIndices,
                onTableTap: onTableTap,
                onTableLongPress: onTableLongPress,
                onDragStarted: onDragStarted,
                onDragEnd: onDragEnd,
                onWillAccept: onWillAccept,
                onLeave: onLeave,
                onAccept: onAccept,
                onCloseIconTap: onCloseIconTap,
              ),
            );
          },
        );
      },
    );
  }
}

