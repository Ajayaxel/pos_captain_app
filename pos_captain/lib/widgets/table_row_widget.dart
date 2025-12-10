import 'package:flutter/material.dart';
import '../models/table_model.dart';
import 'draggable_table_item_widget.dart';

class TableRowWidget extends StatelessWidget {
  final List<int> row;
  final List<TableModel> tables;
  final double regularWidth;
  final double mergedWidth;
  final double spacing;
  final double leftPadding;
  final double rightPadding;
  final double tableHeight;
  final int placeholderIndex;
  final int mergedMarkerIndex;
  final Map<int, bool> targetIndices;
  final Map<int, bool> selectedIndices;
  final ValueChanged<int> onTableTap;
  final ValueChanged<int>? onTableLongPress;
  final ValueChanged<int> onDragStarted;
  final ValueChanged<int> onDragEnd;
  final ValueChanged<int> onWillAccept;
  final VoidCallback onLeave;
  final ValueChanged<int> onAccept;
  final ValueChanged<int>? onCloseIconTap;

  const TableRowWidget({
    super.key,
    required this.row,
    required this.tables,
    required this.regularWidth,
    required this.mergedWidth,
    required this.spacing,
    required this.leftPadding,
    required this.rightPadding,
    required this.tableHeight,
    required this.placeholderIndex,
    required this.mergedMarkerIndex,
    required this.targetIndices,
    required this.selectedIndices,
    required this.onTableTap,
    this.onTableLongPress,
    required this.onDragStarted,
    required this.onDragEnd,
    required this.onWillAccept,
    required this.onLeave,
    required this.onAccept,
    this.onCloseIconTap,
  });

  Widget _buildPlaceholder(int position) {
    return Padding(
      padding: EdgeInsets.only(
        right: position < row.length - 1 ? spacing : 0,
      ),
      child: SizedBox(
        width: regularWidth,
        height: tableHeight,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: leftPadding),
        ...row.asMap().entries.map((entry) {
          final position = entry.key;
          final index = entry.value;

          if (index == placeholderIndex || index == mergedMarkerIndex) {
            if (index == mergedMarkerIndex) {
              return const SizedBox.shrink();
            }
            return _buildPlaceholder(position);
          }

          final table = tables[index];
          final isMerged = table.isMerged;
          final itemWidth = isMerged ? mergedWidth : regularWidth;
          final isTarget = targetIndices[index] ?? false;
          final isSelected = selectedIndices[index] ?? false;

          return DraggableTableItemWidget(
            table: table,
            index: index,
            itemWidth: itemWidth,
            spacing: spacing,
            position: position,
            rowLength: row.length,
            isTarget: isTarget,
            isSelected: isSelected,
            onTap: () => onTableTap(index),
            onLongPress: onTableLongPress != null
                ? () => onTableLongPress!(index)
                : null,
            onDragStarted: onDragStarted,
            onDragEnd: onDragEnd,
            onWillAccept: onWillAccept,
            onLeave: onLeave,
            onAccept: onAccept,
            onCloseIconTap: onCloseIconTap != null
                ? () => onCloseIconTap!(index)
                : null,
          );
        }).toList(),
        SizedBox(width: rightPadding),
      ],
    );
  }
}

