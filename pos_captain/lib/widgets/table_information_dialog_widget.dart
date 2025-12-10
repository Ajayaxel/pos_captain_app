import 'package:flutter/material.dart';

class TableInformationDialog extends StatefulWidget {
  final Function(String tableName, String shape, String zone, int capacity, String floor, bool isActive)? onCreate;

  const TableInformationDialog({
    super.key,
    this.onCreate,
  });

  @override
  State<TableInformationDialog> createState() => _TableInformationDialogState();
}

class _TableInformationDialogState extends State<TableInformationDialog> {
  final TextEditingController _tableNameController = TextEditingController();
  final TextEditingController _capacityController = TextEditingController();
  String? _selectedShape;
  String? _selectedZone;
  String? _selectedFloor;
  bool _isActive = false;

  final List<String> _shapes = ['Rectangle', 'Circle', 'Square', 'Oval'];
  final List<String> _zones = ['Indoor', 'Outdoor', 'VIP', 'Bar'];
  final List<String> _floors = ['Floor1', 'Floor2', 'Floor3'];

  @override
  void dispose() {
    _tableNameController.dispose();
    _capacityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(28),
        constraints: const BoxConstraints(maxWidth: 500),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Table Information',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 24),
            // Table Name
            TextField(
              controller: _tableNameController,
              decoration: InputDecoration(
                labelText: 'Table Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Shape Dropdown
            DropdownButtonFormField<String>(
              value: _selectedShape,
              decoration: InputDecoration(
                labelText: 'Shape',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                suffixIcon: const Icon(Icons.arrow_drop_down),
              ),
              items: _shapes.map((String shape) {
                return DropdownMenuItem<String>(
                  value: shape,
                  child: Text(shape),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedShape = newValue;
                });
              },
            ),
            const SizedBox(height: 16),
            // Zone Dropdown
            DropdownButtonFormField<String>(
              value: _selectedZone,
              decoration: InputDecoration(
                labelText: 'Zone',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                suffixIcon: const Icon(Icons.arrow_drop_down),
              ),
              items: _zones.map((String zone) {
                return DropdownMenuItem<String>(
                  value: zone,
                  child: Text(zone),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedZone = newValue;
                });
              },
            ),
            const SizedBox(height: 16),
            // Capacity
            TextField(
              controller: _capacityController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Capacity',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Floor Dropdown
            DropdownButtonFormField<String>(
              value: _selectedFloor,
              decoration: InputDecoration(
                labelText: 'Floor',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                suffixIcon: const Icon(Icons.arrow_drop_down),
              ),
              items: _floors.map((String floor) {
                return DropdownMenuItem<String>(
                  value: floor,
                  child: Text(floor),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedFloor = newValue;
                });
              },
            ),
            const SizedBox(height: 16),
            // Active Checkbox
            Row(
              children: [
                Checkbox(
                  value: _isActive,
                  onChanged: (bool? value) {
                    setState(() {
                      _isActive = value ?? false;
                    });
                  },
                ),
                const Text(
                  'Active',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 33,
                      vertical: 13,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: const BorderSide(color: Colors.red, width: 1),
                    ),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    final tableName = _tableNameController.text.trim();
                    final capacityText = _capacityController.text.trim();
                    
                    if (tableName.isEmpty || capacityText.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please fill in all required fields'),
                        ),
                      );
                      return;
                    }

                    final capacity = int.tryParse(capacityText);
                    if (capacity == null || capacity <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a valid capacity'),
                        ),
                      );
                      return;
                    }

                    widget.onCreate?.call(
                      tableName,
                      _selectedShape ?? _shapes[0],
                      _selectedZone ?? _zones[0],
                      capacity,
                      _selectedFloor ?? _floors[0],
                      _isActive,
                    );
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 33,
                      vertical: 13,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Create',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

