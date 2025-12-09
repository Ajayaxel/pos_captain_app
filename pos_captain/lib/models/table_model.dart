enum TableStatus {
  cleaning,
  occupied,
  available,
}

class TableModel {
  final String tableId;
  final int timeMinutes;
  final int capacity;
  final double price;
  final String location;
  final TableStatus status;
  final bool showCloseIcon;
  final bool isMerged;
  final List<String>? mergedTableIds; // IDs of tables that were merged
  final bool isHidden; // True if this table is part of a merged group and should be hidden

  const TableModel({
    required this.tableId,
    required this.timeMinutes,
    required this.capacity,
    required this.price,
    required this.location,
    required this.status,
    this.showCloseIcon = false,
    this.isMerged = false,
    this.mergedTableIds,
    this.isHidden = false,
  });

  TableModel copyWith({
    String? tableId,
    int? timeMinutes,
    int? capacity,
    double? price,
    String? location,
    TableStatus? status,
    bool? showCloseIcon,
    bool? isMerged,
    List<String>? mergedTableIds,
    bool? isHidden,
  }) {
    return TableModel(
      tableId: tableId ?? this.tableId,
      timeMinutes: timeMinutes ?? this.timeMinutes,
      capacity: capacity ?? this.capacity,
      price: price ?? this.price,
      location: location ?? this.location,
      status: status ?? this.status,
      showCloseIcon: showCloseIcon ?? this.showCloseIcon,
      isMerged: isMerged ?? this.isMerged,
      mergedTableIds: mergedTableIds ?? this.mergedTableIds,
      isHidden: isHidden ?? this.isHidden,
    );
  }

  String get timeText => timeMinutes == 0 ? "0 min" : "$timeMinutes min";
  String get capacityText => "Capacity:$capacity";
  String get priceText => "₹ ${price.toInt()}";
}

