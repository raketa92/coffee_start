import 'package:flutter/material.dart';

class CoffeeBottomNavBar extends StatelessWidget {
  final ValueChanged<int> onItemTapped;
  final int selectedIndex;

  const CoffeeBottomNavBar({
    super.key,
    required this.onItemTapped,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.blueGrey[800],
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      child: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(icon: Icons.home_outlined, index: 0, label: 'Home'),
            _buildNavItem(
                icon: Icons.store_outlined, index: 1, label: 'Stores'),
            _buildNavItem(
                icon: Icons.favorite_border_outlined,
                index: 2,
                label: 'Favorites'),
            _buildNavItem(
                icon: Icons.shopping_bag_outlined, index: 3, label: 'Cart'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required int index,
    required String label,
  }) {
    bool isSelected = index == selectedIndex;
    return Expanded(
      child: InkWell(
        onTap: () => onItemTapped(index),
        borderRadius: BorderRadius.circular(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 28, color: isSelected ? Colors.red : Colors.white),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? Colors.red : Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
