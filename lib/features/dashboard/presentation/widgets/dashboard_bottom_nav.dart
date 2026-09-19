import 'package:flutter/material.dart';

class DashboardBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const DashboardBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      elevation: 8,
      selectedItemColor: const Color(0xff16A34A),
      unselectedItemColor: Colors.grey,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.receipt_long_outlined),
          label: "Bills",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.payments_outlined),
          label: "Payments",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.support_agent_outlined),
          label: "Support",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings_accessibility_outlined),
          label: "Profile",
        ),
      ],
    );
  }
}