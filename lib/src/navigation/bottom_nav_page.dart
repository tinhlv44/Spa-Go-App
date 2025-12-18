import 'package:flutter/material.dart';

import '../app/presentation/pages/account.screen.dart';
import '../app/presentation/pages/home_screens.dart';
//import '../../screens/map_screen.dart'; demo
import '../../theme/app_colors.dart';
import '../app/presentation/pages/state_booking_screen.dart';
import '../features/spa/presentation/pages/map_page.dart';

class BottomNavPage extends StatefulWidget {
  const BottomNavPage({super.key});

  @override
  State<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomeScreens(),
    //const MapScreen(), // Không truyền lat/lng sớm
    BookingScreen(),

    const AccountTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Khám phá'),
          //BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Bản đồ'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Đặt lịch'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Tài khoản'),
        ],
      ),
    );
  }
}
