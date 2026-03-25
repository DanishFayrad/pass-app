import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:password_manager/screens/favouritesscreen.dart';
import '../constants/AppColors.dart';
import 'add_items screen.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final GlobalKey<CurvedNavigationBarState> _navBarKey = GlobalKey();

  final List<Widget> _screens = const [
    HomeScreen(),
    AddItemScreen(),
    favoritesscreen(),
    //SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _screens[_currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        key: _navBarKey,
        index: _currentIndex,
        height: 65,
        color: const Color(0xFF1C1C2E),
        backgroundColor: AppColors.background,
        buttonBackgroundColor: AppColors.primary,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 400),
        items: const [
          CurvedNavigationBarItem(
            child: Icon(Icons.menu, color: Colors.white, size: 22),
            label: 'My Items',
            labelStyle: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.add, color: Colors.white, size: 26),
            label: 'Add Items',
            labelStyle: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.favorite_border, color: Colors.white, size: 22),
            label: 'Favourites',
            labelStyle: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.settings_outlined, color: Colors.white, size: 22),
            label: 'Setting',
            labelStyle: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}