import 'package:flutter/material.dart';

class ServiceTypeWidget extends StatefulWidget {
  const ServiceTypeWidget({super.key});

  @override
  State<ServiceTypeWidget> createState() => _ServiceTypeWidgetState();
}

class _ServiceTypeWidgetState extends State<ServiceTypeWidget> {
  String selectedServiceType = "Dine In";

  static const Color selectedContainerBackground = Color(0xffFFEEEA);
  static const Color selectedContainerBorder = Color(0xffE12601);
  static const Color selectedTextColor = Color(0xffE12601);
  static const Color unselectedContainerBackground = Color(0xffF6F6F6);
  static const Color unselectedTextColor = Colors.black;
  static const Color cleaningColor = Color(0xffCBE7FF);
  static const Color occupiedColor = Color(0xffFFB7A8);
  static const Color availableColor = Color.fromARGB(255, 173, 172, 172);

  Widget _buildServiceButton(String type, IconData icon) {
    bool isSelected = selectedServiceType == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedServiceType = type;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? selectedContainerBackground : unselectedContainerBackground,
          borderRadius: BorderRadius.circular(5),
          border: isSelected ? Border.all(color: selectedContainerBorder, width: 1) : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? selectedTextColor : unselectedTextColor),
            SizedBox(width: 10),
            Text(
              type,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: isSelected ? selectedTextColor : unselectedTextColor),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          _buildServiceButton("Dine In", Icons.table_restaurant),
          SizedBox(width: 10),
          _buildServiceButton("Takeaway", Icons.inventory_2),
          SizedBox(width: 10),
          _buildServiceButton("Delivery", Icons.local_shipping),
          Spacer(),
          CircleAvatar(radius: 10, backgroundColor: cleaningColor),
          SizedBox(width: 10),
          Text(
            "Cleaning",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          SizedBox(width: 15),
          CircleAvatar(radius: 10, backgroundColor: occupiedColor),
          SizedBox(width: 10),
          Text(
            "Occupied",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          SizedBox(width: 15),
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: availableColor, width: 2),
            ),
          ),
          SizedBox(width: 10),
          Text(
            "Available",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
