import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';


class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': 'assets/icons/Home.png', 'label': 'Home'},
      {'icon': 'assets/icons/Profile.png', 'label': 'Profile'},
      {'icon': 'assets/icons/Swipe.png', 'label': 'Swipe'},
      {'icon': 'assets/icons/Match.png', 'label': 'Match'},
      {'icon': 'assets/icons/Setting .png', 'label': 'Setting'},
    ];

    // Optional: Custom highlight color for Profile
    Color _iconColor(int index) {
      if (index == currentIndex) {
        if (index == 1) return Colors.redAccent; // Profile special color
        return AppColors.primary;
      }
      return Colors.grey;
    }

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final selected = index == currentIndex;
          return AnimatedContainer(
            duration: Duration(milliseconds: 250),
            curve: Curves.ease,
            padding: selected
                ? const EdgeInsets.symmetric(horizontal: 18, vertical: 8)
                : const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
            decoration: selected
                ? BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(24),
                  )
                : null,
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => onTap(index),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    items[index]['icon']! as String,
                    width: 28,
                    height: 28,
                    color: _iconColor(index),
                  ),
                  // Optionally show label only for selected
                  if (selected)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        (items[index]['label']! as String),
                        style: TextStyle(
                          color: _iconColor(index),
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
} 