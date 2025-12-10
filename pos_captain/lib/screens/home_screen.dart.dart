import 'package:flutter/material.dart';
import '../widgets/header_widget.dart';
import '../widgets/service_type_widget.dart';
import '../widgets/table_grid_widget.dart';
import '../widgets/cancel_table_dialog_widget.dart';
import '../widgets/table_information_dialog_widget.dart';
import '../models/table_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const double _containerPaddingTop = 12.0;
  static const double _containerPaddingBottom = 0.0;
  static const double _containerPaddingHorizontal = 10.0;

  List<TableModel> _tables = [];
  int? _draggedTableIndex;
  int? _targetTableIndex;
  int? _selectedTableIndex;

  @override
  void initState() {
    super.initState();
    _tables = _initializeTables();
  }

  List<TableModel> _initializeTables() {
    return [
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
  }

  void _handleTableMerge(int draggedIndex, int targetIndex) {
    if (draggedIndex == targetIndex) return;

    final draggedTable = _tables[draggedIndex];
    final targetTable = _tables[targetIndex];

    if (draggedTable.status != TableStatus.available ||
        targetTable.status != TableStatus.available) {
      return;
    }

    if (draggedTable.isMerged || targetTable.isMerged) {
      return;
    }

    if (draggedTable.isHidden || targetTable.isHidden) {
      return;
    }

    setState(() {
      final mergedTableIds = [draggedTable.tableId, targetTable.tableId];
      final mergedCapacity = draggedTable.capacity + targetTable.capacity;
      final mergedPrice = draggedTable.price + targetTable.price;

      _tables[draggedIndex] = draggedTable.copyWith(
        isMerged: true,
        mergedTableIds: mergedTableIds,
        capacity: mergedCapacity,
        price: mergedPrice,
      );

      _tables[targetIndex] = targetTable.copyWith(
        isHidden: true,
      );
    });
  }

  void _handleTableTap(int index) {
    final table = _tables[index];

    if (table.isMerged) {
      _handleTableUnmerge(index);
      return;
    }

    if (table.status != TableStatus.available || table.isHidden) {
      _selectedTableIndex = null;
      setState(() {});
      return;
    }

    if (_selectedTableIndex == null) {
      _selectedTableIndex = index;
      setState(() {});
      return;
    }

    if (_selectedTableIndex == index) {
      _selectedTableIndex = null;
      setState(() {});
      return;
    }

    _handleTableMerge(_selectedTableIndex!, index);
    _selectedTableIndex = null;
  }

  void _handleTableUnmerge(int mergedTableIndex) {
    final mergedTable = _tables[mergedTableIndex];
    if (!mergedTable.isMerged || mergedTable.mergedTableIds == null) return;

    setState(() {
      final originalTableIds = mergedTable.mergedTableIds!;
      if (originalTableIds.length != 2) return;

      final hiddenTableIndex = _tables.indexWhere(
        (table) => table.tableId == originalTableIds[1] && table.isHidden,
      );

      if (hiddenTableIndex == -1) return;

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

  void _handleCloseIconTap(int tableIndex) {
    final table = _tables[tableIndex];
    // Show dialog for occupied tables or merged tables
    final shouldShowDialog = table.isMerged || table.status == TableStatus.occupied;
    if (!shouldShowDialog) return;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CancelTableDialog(
          tableIndex: tableIndex,
          table: table,
          onSubmitted: () {
            setState(() {
              if (table.isMerged && table.mergedTableIds != null) {
                // Handle merged table cancellation - unmerge and set both to available
                final originalTableIds = table.mergedTableIds!;
                if (originalTableIds.length == 2) {
                  // Update the merged table
                  _tables[tableIndex] = table.copyWith(
                    status: TableStatus.available,
                    timeMinutes: 0,
                    price: 0,
                    showCloseIcon: false,
                    isMerged: false,
                    mergedTableIds: null,
                    tableId: originalTableIds[0],
                    capacity: table.capacity ~/ 2,
                  );

                  // Find and update the hidden table
                  final hiddenTableIndex = _tables.indexWhere(
                    (t) => t.tableId == originalTableIds[1] && t.isHidden,
                  );
                  if (hiddenTableIndex != -1) {
                    _tables[hiddenTableIndex] = _tables[hiddenTableIndex].copyWith(
                      isHidden: false,
                      status: TableStatus.available,
                      timeMinutes: 0,
                      price: 0,
                      showCloseIcon: false,
                    );
                  }
                }
              } else {
                // Handle regular table cancellation
                _tables[tableIndex] = table.copyWith(
                  status: TableStatus.available,
                  timeMinutes: 0,
                  price: 0,
                  showCloseIcon: false,
                );
              }
            });
          },
        );
      },
    );
  }

  void _showTableInformationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return TableInformationDialog(
          onCreate: (tableName, shape, zone, capacity, floor, isActive) {
            // Generate a new table ID
            final existingIds = _tables.map((t) => t.tableId).toList();
            int tableNumber = 1;
            String newTableId;
            do {
              newTableId = 'T${tableNumber.toString().padLeft(2, '0')}';
              tableNumber++;
            } while (existingIds.contains(newTableId) && tableNumber < 100);

            // Create location string
            final location = '$zone. $floor';

            // Create new table
            final newTable = TableModel(
              tableId: newTableId,
              timeMinutes: 0,
              capacity: capacity,
              price: 0,
              location: location,
              status: isActive ? TableStatus.available : TableStatus.cleaning,
              showCloseIcon: false,
            );

            setState(() {
              _tables.add(newTable);
            });
          },
        );
      },
    );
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
            const ServiceTypeWidget(),
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(
                  left: _containerPaddingHorizontal,
                  right: _containerPaddingHorizontal,
                  top: _containerPaddingTop,
                  bottom: _containerPaddingBottom,
                ),
                child: TableGridWidget(
                  tables: _tables,
                  draggedTableIndex: _draggedTableIndex,
                  targetTableIndex: _targetTableIndex,
                  selectedTableIndex: _selectedTableIndex,
                  onTableTap: _handleTableTap,
                  onTableLongPress: (index) {
                    final table = _tables[index];
                    if (table.isMerged) {
                      _handleTableUnmerge(index);
                    }
                  },
                  onDragStarted: (index) {
                    setState(() {
                      _draggedTableIndex = index;
                    });
                  },
                  onDragEnd: (index) {
                    setState(() {
                      if (_targetTableIndex == null) {
                        _draggedTableIndex = null;
                      }
                    });
                  },
                  onWillAccept: (index) {
                    setState(() {
                      _targetTableIndex = index;
                    });
                  },
                  onLeave: () {
                    setState(() {
                      _targetTableIndex = null;
                    });
                  },
                  onAccept: (index) {
                    if (_draggedTableIndex != null && _targetTableIndex != null) {
                      _handleTableMerge(_draggedTableIndex!, _targetTableIndex!);
                    }
                    setState(() {
                      _draggedTableIndex = null;
                      _targetTableIndex = null;
                    });
                  },
                  onCloseIconTap: _handleCloseIconTap,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showTableInformationDialog();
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
