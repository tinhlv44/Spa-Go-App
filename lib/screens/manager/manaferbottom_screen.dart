import 'package:flutter/material.dart';
import 'package:spa_time_app/screens/manager/account_screen.dart';
import 'package:spa_time_app/screens/manager/dashboard_screen.dart';
import 'package:spa_time_app/screens/manager/serive_screen.dart';
import 'package:spa_time_app/screens/manager/staff_screen.dart';

class ManagerBottomTabPage extends StatefulWidget {
  const ManagerBottomTabPage({super.key});

  @override
  State<ManagerBottomTabPage> createState() => _ManagerBottomTabPageState();
}

class _ManagerBottomTabPageState extends State<ManagerBottomTabPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    ManagerDashboardScreen(),
    ManageServicesScreen(),
    ManageStaffScreen(),
    ManagerAccountScreen(),
  ];

  final List<String> _titles = [
    'Dashboard',
    'Quản lý dịch vụ',
    'Quản lý nhân viên',
    'Tài khoản',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_currentIndex])),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.lightBlue,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build_circle),
            label: 'Dịch vụ',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Nhân viên'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Tài khoản'),
        ],
      ),
    );
  }
}
