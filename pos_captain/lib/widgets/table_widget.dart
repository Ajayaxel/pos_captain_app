import 'package:flutter/material.dart';
import '../models/table_model.dart';

class TableWidget extends StatelessWidget {
  final TableModel table;
  final VoidCallback? onCloseIconTap;

  const TableWidget({
    super.key,
    required this.table,
    this.onCloseIconTap,
  });

  // Text styles
  static const TextStyle _topTextStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: Colors.black,
  );

  static const TextStyle _tableNumberStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );

  static const TextStyle _priceStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: Colors.grey,
  );

  static const TextStyle _locationStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: Colors.black,
  );

  // Status colors
  static Color _getStatusColor(TableStatus status, bool isMerged) {
    if (isMerged) {
      return const Color(0xFFFFB6C1); // Rose/Pink color for merged tables
    }
    switch (status) {
      case TableStatus.cleaning:
        return const Color(0xffADDAFF); // Blue
      case TableStatus.occupied:
        return const Color(0xFFFFB7A8); // Light red/salmon
      case TableStatus.available:
        return Colors.white;
    }
  }

  // Table dimensions
  static const double regularTableWidth = 240.0;
  static const double mergedTableWidth = 480.0; // regularTableWidth * 2

  @override
  Widget build(BuildContext context) {
    final double tableWidth = table.isMerged ? mergedTableWidth : regularTableWidth;
    
    return SizedBox(
      width: tableWidth,
      height: 160,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            width: tableWidth,
            height: 160,
            decoration: BoxDecoration(
              color: _getStatusColor(table.status, table.isMerged),
              borderRadius: BorderRadius.circular(7),
              border: table.status == TableStatus.available && !table.isMerged
                  ? Border.all(color: Colors.grey.shade300, width: 1)
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top row: Time and Capacity
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(table.timeText, style: _topTextStyle),
                    Text(table.capacityText, style: _topTextStyle),
                  ],
                ),
                // Center: Table ID and Price (vertically and horizontally centered)
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          table.isMerged && table.mergedTableIds != null
                              ? table.mergedTableIds!.join(" + ")
                              : table.tableId,
                          style: _tableNumberStyle,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          table.priceText,
                          style: _priceStyle,
                        ),
                      ],
                    ),
                  ),
                ),
                // Bottom text: Location
                Text(table.location, style: _locationStyle),
              ],
            ),
          ),
          // Close icon for occupied tables and merged tables
          if ((table.status == TableStatus.occupied && table.showCloseIcon) || 
              table.isMerged)
            Positioned(
              top: 1,
              right: 3,
              child: GestureDetector(
                onTap: onCloseIconTap,
                behavior: HitTestBehavior.opaque,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
