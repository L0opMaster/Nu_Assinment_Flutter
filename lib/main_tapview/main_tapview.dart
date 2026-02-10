import 'package:flutter/material.dart';
import 'package:monkey_food_app/Profile/profile_view.dart';
import 'package:monkey_food_app/home/home.dart';
import 'package:monkey_food_app/menu/menu_view.dart';
import 'package:monkey_food_app/more/more.dart';
import 'package:monkey_food_app/offers/offer_screen.dart';

class MainTapbar extends StatefulWidget {
  const MainTapbar({super.key});

  @override
  State<MainTapbar> createState() => _MainTapbarState();
}

class _MainTapbarState extends State<MainTapbar> {
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          Home(),
          MenuView(),
          OfferScreen(),
          ProfileView(),
          MoreState(),
        ],
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _currentIndex = 0;
          });
        },
        shape: const CircleBorder(),
        backgroundColor: _currentIndex == 0 ? Colors.white : Color(0xFFFC702F),
        child: Icon(
          Icons.home,
          size: 30,
          color: _currentIndex == 4 ? Colors.pink : Colors.black,
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        height: 90,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: const Color(0xFFFC702F),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavBarItem(Icons.menu, 'Menu', 1),
            _buildNavBarItem(Icons.local_offer, 'Offers', 2),
            const SizedBox(width: 40),
            _buildNavBarItem(Icons.person, 'Profile', 3),
            _buildNavBarItem(Icons.settings, 'More', 4),
          ],
        ),
      ),
    );
  }

  Widget _buildNavBarItem(IconData icon, String label, int index) {
    bool isSelected = _currentIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? Colors.white : Colors.grey.shade800),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey.shade800,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
