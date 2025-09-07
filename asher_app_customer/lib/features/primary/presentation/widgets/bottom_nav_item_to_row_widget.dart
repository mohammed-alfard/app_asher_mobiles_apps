import 'package:flutter/material.dart';

class BottomNavItemToRowWidget extends StatelessWidget {
  const BottomNavItemToRowWidget({super.key, required this.icon, required this.label, this.onTap});
 final IconData icon;
 final String label;
 final bool isSelected = false;
 final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.blue : Colors.grey, // Customize colors
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? Colors.blue : Colors.grey, // Customize colors
            ),
          ),
        ],
      ),
    ),
  );
  }
}
