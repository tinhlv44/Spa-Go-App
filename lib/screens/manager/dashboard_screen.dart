import 'package:flutter/material.dart';

class ManagerDashboardScreen extends StatelessWidget {
  const ManagerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dashboard', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _DashboardItem(title: 'Tổng dịch vụ', value: '15'),
                    _DashboardItem(title: 'Nhân viên', value: '8'),
                    _DashboardItem(title: 'Đơn hàng', value: '32'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Thông báo mới',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: const [
                  ListTile(
                    leading: Icon(
                      Icons.notification_important,
                      color: Colors.blue,
                    ),
                    title: Text('Có đơn hàng mới từ khách'),
                    subtitle: Text('3 phút trước'),
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.notification_important,
                      color: Colors.blue,
                    ),
                    title: Text('Nhân viên A đăng ký nghỉ phép'),
                    subtitle: Text('1 giờ trước'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardItem extends StatelessWidget {
  final String title;
  final String value;

  const _DashboardItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
