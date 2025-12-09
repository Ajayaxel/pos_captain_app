import 'package:flutter/material.dart';
import 'package:pos_captain/widgets/table_widget.dart';
import '../widgets/header_widget.dart';
import '../widgets/service_type_widget.dart';
import '../models/table_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // Sample table data matching the design
  // Pattern: Row 1 = Blue, Red, Red, White | Row 2 = White, White, White, Red (repeating)
  List<TableModel> _tables = [
    // Row 1: Blue, Red, Red, White
    const TableModel(
      tableId: "T04",
      timeMinutes: 5,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.cleaning,
    ),
    const TableModel(
      tableId: "T05",
      timeMinutes: 15,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.occupied,
      showCloseIcon: true,
    ),
    const TableModel(
      tableId: "T06",
      timeMinutes: 10,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.occupied,
      showCloseIcon: true,
    ),
    const TableModel(
      tableId: "T07",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    // Row 2: White, White, White, Red
    const TableModel(
      tableId: "T08",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    const TableModel(
      tableId: "T09",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    const TableModel(
      tableId: "T10",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    const TableModel(
      tableId: "T11",
      timeMinutes: 10,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.occupied,
      showCloseIcon: true,
    ),
    // Row 3: Blue, Red, Red, White
    const TableModel(
      tableId: "T12",
      timeMinutes: 5,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.cleaning,
    ),
    const TableModel(
      tableId: "T13",
      timeMinutes: 15,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.occupied,
      showCloseIcon: true,
    ),
    const TableModel(
      tableId: "T14",
      timeMinutes: 10,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.occupied,
      showCloseIcon: true,
    ),
    const TableModel(
      tableId: "T15",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    // Row 4: White, White, White, Red
    const TableModel(
      tableId: "T16",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    const TableModel(
      tableId: "T17",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    const TableModel(
      tableId: "T18",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    const TableModel(
      tableId: "T19",
      timeMinutes: 15,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.occupied,
      showCloseIcon: true,
    ),
    // Row 5: Blue, Red, Red, White
    const TableModel(
      tableId: "T20",
      timeMinutes: 5,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.cleaning,
    ),
    const TableModel(
      tableId: "T21",
      timeMinutes: 10,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.occupied,
      showCloseIcon: true,
    ),
    const TableModel(
      tableId: "T22",
      timeMinutes: 15,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.occupied,
      showCloseIcon: true,
    ),
    const TableModel(
      tableId: "T23",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    // Row 6: White, White, White, Red
    const TableModel(
      tableId: "T24",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    const TableModel(
      tableId: "T25",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    const TableModel(
      tableId: "T26",
      timeMinutes: 0,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.available,
    ),
    const TableModel(
      tableId: "T27",
      timeMinutes: 15,
      capacity: 4,
      price: 190,
      location: "Indoor. Floor1",
      status: TableStatus.occupied,
      showCloseIcon: true,
    ),
  ];

  int? _draggedTableIndex;
  int? _targetTableIndex;
  int? _selectedTableIndex; // For tap-to-merge

  void _handleTableMerge(int draggedIndex, int targetIndex) {
    if (draggedIndex == targetIndex) return;

    final draggedTable = _tables[draggedIndex];
    final targetTable = _tables[targetIndex];

    // Only allow merging of available tables
    if (draggedTable.status != TableStatus.available ||
        targetTable.status != TableStatus.available) {
      return;
    }

    // Don't merge if either table is already merged
    if (draggedTable.isMerged || targetTable.isMerged) {
      return;
    }

    // Don't merge if either table is hidden (part of another merge)
    if (draggedTable.isHidden || targetTable.isHidden) {
      return;
    }

    setState(() {
      // Create merged table with combined capacity
      final mergedTableIds = [draggedTable.tableId, targetTable.tableId];
      final mergedCapacity = draggedTable.capacity + targetTable.capacity;
      final mergedPrice = draggedTable.price + targetTable.price;

      // Update the dragged table to be the merged table
      _tables[draggedIndex] = draggedTable.copyWith(
        isMerged: true,
        mergedTableIds: mergedTableIds,
        capacity: mergedCapacity,
        price: mergedPrice,
      );

      // Hide the target table
      _tables[targetIndex] = targetTable.copyWith(
        isHidden: true,
      );
    });
  }

  void _handleTableTap(int index) {
    final table = _tables[index];
    
    // If table is merged, unmerge on tap
    if (table.isMerged) {
      _handleTableUnmerge(index);
      return;
    }

    // If table is not available, do nothing
    if (table.status != TableStatus.available || table.isHidden) {
      _selectedTableIndex = null;
      setState(() {});
      return;
    }

    // If no table is selected, select this one
    if (_selectedTableIndex == null) {
      _selectedTableIndex = index;
      setState(() {});
      return;
    }

    // If this table is already selected, deselect it
    if (_selectedTableIndex == index) {
      _selectedTableIndex = null;
      setState(() {});
      return;
    }

    // If another table is selected, merge them
    _handleTableMerge(_selectedTableIndex!, index);
    _selectedTableIndex = null;
  }

  void _handleTableUnmerge(int mergedTableIndex) {
    final mergedTable = _tables[mergedTableIndex];
    if (!mergedTable.isMerged || mergedTable.mergedTableIds == null) return;

    setState(() {
      final originalTableIds = mergedTable.mergedTableIds!;
      if (originalTableIds.length != 2) return;

      // Find the hidden table
      final hiddenTableIndex = _tables.indexWhere(
        (table) => table.tableId == originalTableIds[1] && table.isHidden,
      );

      if (hiddenTableIndex == -1) return;

      // Restore original tables
      final originalCapacity = mergedTable.capacity ~/ 2;
      final originalPrice = mergedTable.price / 2;

      _tables[mergedTableIndex] = mergedTable.copyWith(
        isMerged: false,
        mergedTableIds: null,
        capacity: originalCapacity,
        price: originalPrice,
        tableId: originalTableIds[0],
      );

      _tables[hiddenTableIndex] = _tables[hiddenTableIndex].copyWith(
        isHidden: false,
        tableId: originalTableIds[1],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            HeaderWidget(
              onMenuTap: () {
                // Handle menu/drawer toggle
              },
              onDarkModeTap: () {
                // Handle dark mode toggle
              },
              onNotificationTap: () {
                // Handle notifications
              },
              onProfileTap: () {
                // Handle profile tap
              },
              onSearchChanged: (value) {
                // Handle search text changes
              },
            ),
            // Service Type Selection and Status Legend
            const ServiceTypeWidget(),
            // Table Grid
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(left: 10, right: 10, top: 12, bottom: 0),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // Calculate widths to ensure exactly 4 containers per row
                    const double leftPadding = 12.0;
                    const double rightPadding = 12.0;
                    const double horizontalPadding = leftPadding + rightPadding; // 12 + 12
                    const double spacing = 25.0;
                    const int columnsPerRow = 4;
                    final double availableWidth = constraints.maxWidth - horizontalPadding;
                    final double regularWidth = (availableWidth - (spacing * (columnsPerRow - 1))) / columnsPerRow;
                    final double mergedWidth = (regularWidth * 2) + spacing; // 2 columns + 1 spacing
                    
                    // Collect all visible tables (not hidden)
                    List<int> visibleTableIndices = [];
                    for (int i = 0; i < _tables.length; i++) {
                      if (!_tables[i].isHidden) {
                        visibleTableIndices.add(i);
                      }
                    }
                    
                    // Organize visible tables into rows
                    // Top rows: exactly 4 containers per row (fill with placeholders if needed)
                    // Last row: can have less than 4 containers (no placeholders)
                    List<List<int>> rows = [];
                    List<int> currentRow = [];
                    int currentRowSlots = 0;
                    
                    for (int i = 0; i < visibleTableIndices.length; i++) {
                      int tableIndex = visibleTableIndices[i];
                      int slotsNeeded = _tables[tableIndex].isMerged ? 2 : 1;
                      
                      // If adding this table would exceed 4 slots, start a new row
                      if (currentRowSlots + slotsNeeded > columnsPerRow) {
                        // Fill current row to exactly 4 containers with placeholders
                        while (currentRowSlots < columnsPerRow) {
                          currentRow.add(-1); // -1 indicates placeholder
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
                    
                    // Add the last row if it has items (don't fill with placeholders)
                    if (currentRow.isNotEmpty) {
                      rows.add(currentRow);
                    }
                    
                    // Reorganize: Move bottom containers up to fill gaps in top rows
                    // Based on closest number model - fill gaps from top to bottom
                    if (rows.length > 1) {
                      // Collect all tables from the last row
                      List<int> bottomRowTables = [];
                      if (rows.isNotEmpty) {
                        final lastRow = rows.last;
                        for (int item in lastRow) {
                          if (item != -1) {
                            bottomRowTables.add(item);
                          }
                        }
                      }
                      
                      // If we have tables in the bottom row, try to fill gaps in top rows
                      if (bottomRowTables.isNotEmpty) {
                        // Go through all rows except the last one, from top to bottom
                        for (int rowIdx = 0; rowIdx < rows.length - 1 && bottomRowTables.isNotEmpty; rowIdx++) {
                          final row = rows[rowIdx];
                          
                          // Calculate current slots used in this row
                          int currentSlots = 0;
                          for (int item in row) {
                            if (item != -1 && item != -2) {
                              currentSlots += _tables[item].isMerged ? 2 : 1;
                            }
                          }
                          
                          // Find placeholder positions and try to fill them
                          for (int pos = 0; pos < row.length && bottomRowTables.isNotEmpty; pos++) {
                            if (row[pos] == -1) {
                              // Found a placeholder, try to fill it
                              int tableToMove = bottomRowTables[0];
                              int slotsNeeded = _tables[tableToMove].isMerged ? 2 : 1;
                              
                              // Check if this table fits in the remaining slots
                              if (currentSlots + slotsNeeded <= columnsPerRow) {
                                if (slotsNeeded == 2) {
                                  // For merged table, need 2 consecutive placeholders
                                  if (pos < row.length - 1 && row[pos + 1] == -1) {
                                    row[pos] = tableToMove;
                                    row[pos + 1] = -2; // Mark as used by merged table
                                    bottomRowTables.removeAt(0);
                                    currentSlots += 2;
                                  }
                                } else {
                                  // Regular table, just replace the placeholder
                                  row[pos] = tableToMove;
                                  bottomRowTables.removeAt(0);
                                  currentSlots += 1;
                                }
                              }
                            }
                          }
                        }
                        
                        // Update the last row with remaining tables (or remove it if empty)
                        if (bottomRowTables.isEmpty) {
                          rows.removeLast();
                        } else {
                          rows[rows.length - 1] = bottomRowTables;
                        }
                      }
                    }
                    
                    return ListView.builder(
                      itemCount: rows.length,
                      itemBuilder: (context, rowIndex) {
                        final row = rows[rowIndex];
                        
                        return Padding(
                          padding: EdgeInsets.only(bottom: rowIndex < rows.length - 1 ? 20 : 0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: leftPadding),
                              ...row.asMap().entries.map((entry) {
                                final int position = entry.key;
                                final int index = entry.value;
                                
                                // Handle placeholder slots (index == -1) and merged table markers (index == -2)
                                if (index == -1 || index == -2) {
                                  // -2 means this slot is part of a merged table, skip rendering
                                  if (index == -2) {
                                    return const SizedBox.shrink();
                                  }
                                  // -1 means empty placeholder, show empty space
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      right: position < row.length - 1 ? spacing : 0,
                                    ),
                                    child: SizedBox(
                                      width: regularWidth,
                                      height: 160, // Match table height
                                    ),
                                  );
                                }
                                
                                final table = _tables[index];
                                final isMerged = table.isMerged;
                                final itemWidth = isMerged ? mergedWidth : regularWidth;
                                
                                return Padding(
                                  padding: EdgeInsets.only(
                                    right: position < row.length - 1 ? spacing : 0,
                                  ),
                                child: SizedBox(
                                  width: itemWidth,
                                  child: DragTarget<TableModel>(
                                    onWillAccept: (data) {
                                      _targetTableIndex = index;
                                      return true;
                                    },
                                    onLeave: (data) {
                                      _targetTableIndex = null;
                                    },
                                    onAccept: (data) {
                                      if (_draggedTableIndex != null && _targetTableIndex != null) {
                                        _handleTableMerge(_draggedTableIndex!, _targetTableIndex!);
                                      }
                                      _draggedTableIndex = null;
                                      _targetTableIndex = null;
                                    },
                                    builder: (context, candidateData, rejectedData) {
                                      final isTarget = _targetTableIndex == index;
                                      final isSelected = _selectedTableIndex == index;
                                      return LongPressDraggable<TableModel>(
                                        data: table,
                                        onDragStarted: () {
                                          _draggedTableIndex = index;
                                        },
                                        onDragEnd: (details) {
                                          if (_targetTableIndex == null) {
                                            _draggedTableIndex = null;
                                          }
                                        },
                                        feedback: Material(
                                          color: Colors.transparent,
                                          child: Opacity(
                                            opacity: 0.7,
                                            child: TableWidget(table: table),
                                          ),
                                        ),
                                        child: GestureDetector(
                                          onTap: () {
                                            _handleTableTap(index);
                                          },
                                          onLongPress: () {
                                            if (table.isMerged) {
                                              _handleTableUnmerge(index);
                                            }
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              border: isTarget
                                                  ? Border.all(color: Colors.blue, width: 2)
                                                  : isSelected
                                                      ? Border.all(color: Colors.green, width: 2)
                                                      : null,
                                              borderRadius: BorderRadius.circular(7),
                                            ),
                                            child: TableWidget(table: table),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              );
                            }).toList(),
                              SizedBox(width: rightPadding),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Handle add table action
        },
        backgroundColor: Colors.white,
        shape: const CircleBorder(
          side: BorderSide(color: Colors.red, width: 2),
        ),
        child: const Icon(
          Icons.table_restaurant,
          color: Colors.red,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

