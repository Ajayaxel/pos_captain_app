import 'package:flutter/material.dart';
import '../models/table_model.dart';
import 'table_widget.dart';

class DraggableTableItemWidget extends StatelessWidget {
  final TableModel table;
  final int index;
  final double itemWidth;
  final double spacing;
  final int position;
  final int rowLength;
  final bool isTarget;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final ValueChanged<int> onDragStarted;
  final ValueChanged<int> onDragEnd;
  final ValueChanged<int> onWillAccept;
  final VoidCallback onLeave;
  final ValueChanged<int> onAccept;
  final VoidCallback? onCloseIconTap;

  const DraggableTableItemWidget({
    super.key,
    required this.table,
    required this.index,
    required this.itemWidth,
    required this.spacing,
    required this.position,
    required this.rowLength,
    required this.isTarget,
    required this.isSelected,
    required this.onTap,
    this.onLongPress,
    required this.onDragStarted,
    required this.onDragEnd,
    required this.onWillAccept,
    required this.onLeave,
    required this.onAccept,
    this.onCloseIconTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        right: position < rowLength - 1 ? spacing : 0,
      ),
      child: SizedBox(
        width: itemWidth,
        child: DragTarget<TableModel>(
          onWillAccept: (data) {
            onWillAccept(index);
            return true;
          },
          onLeave: (data) => onLeave(),
          onAccept: (data) => onAccept(index),
          builder: (context, candidateData, rejectedData) {
            return LongPressDraggable<TableModel>(
              data: table,
              onDragStarted: () => onDragStarted(index),
              onDragEnd: (details) => onDragEnd(index),
              feedback: Material(
                color: Colors.transparent,
                child: Opacity(
                  opacity: 0.7,
                  child: TableWidget(
                    table: table,
                    onCloseIconTap: onCloseIconTap,
                  ),
                ),
              ),
              child: GestureDetector(
                onTap: onTap,
                onLongPress: onLongPress,
                child: Container(
                  decoration: BoxDecoration(
                    border: isTarget
                        ? Border.all(color: Colors.blue, width: 2)
                        : isSelected
                            ? Border.all(color: Colors.green, width: 2)
                            : null,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: TableWidget(
                    table: table,
                    onCloseIconTap: onCloseIconTap,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

