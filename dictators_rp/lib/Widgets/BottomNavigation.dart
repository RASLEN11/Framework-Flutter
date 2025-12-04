import 'dart:ui';

import 'package:flutter/material.dart';

class BottomNavigation extends StatefulWidget {
  final int currentPosition;
  final Function(int) onItemSelected;

  const BottomNavigation({
    super.key,
    required this.currentPosition,
    required this.onItemSelected,
  });

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  // Navigation position constants
  static const int NAV_HOME = 0;
  static const int NAV_APP = 1;
  static const int NAV_STORE = 2;
  static const int NAV_ACCOUNT = 3;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 65,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2), // Semi-transparent white
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: Colors.white.withOpacity(0.8), // White border
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.3), // White glow effect
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 10.0, // Blur intensity
            sigmaY: 10.0,
          ),
          child: Row(
            children: [
              _buildNavItem(
                index: NAV_HOME,
                icon: Icons.home,
                label: 'Home',
                isActive: widget.currentPosition == NAV_HOME,
              ),
              _buildNavItem(
                index: NAV_APP,
                icon: Icons.apps,
                label: 'App',
                isActive: widget.currentPosition == NAV_APP,
              ),
              _buildNavItem(
                index: NAV_STORE,
                icon: Icons.shopping_cart,
                label: 'Store',
                isActive: widget.currentPosition == NAV_STORE,
              ),
              _buildNavItem(
                index: NAV_ACCOUNT,
                icon: Icons.person,
                label: 'Account',
                isActive: widget.currentPosition == NAV_ACCOUNT,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return Expanded(
      child: Material(
        color: const Color.fromARGB(0, 255, 255, 255),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => widget.onItemSelected(index),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon with white color and optional active state enhancement
                Container(
                  width: 24,
                  height: 24,
                  child: Icon(
                    icon,
                    size: 20,
                    color: isActive
                        ? Colors
                              .white // Brighter white for active state
                        : Colors.white.withOpacity(
                            0.8,
                          ), // Slightly transparent white for inactive
                  ),
                ),
                // Label
                const SizedBox(height: 2),
                Text(
                  label,
                  style: TextStyle(
                    color: isActive
                        ? Colors
                              .white // Brighter white for active state
                        : Colors.white.withOpacity(
                            0.8,
                          ), // Slightly transparent white for inactive
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
