import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../src/features/auth/presentation/bloc/auth_bloc.dart';
import '../../src/features/auth/presentation/bloc/auth_event.dart';

class ManagerAccountScreen extends StatelessWidget {
  const ManagerAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mẫu dữ liệu tạm thời
    final String username = 'manager01';
    final String email = 'manager01@example.com';

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tài khoản quản lý',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Tên đăng nhập'),
              subtitle: Text(username),
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email'),
              subtitle: Text(email),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                // Thay đổi mật khẩu hoặc chỉnh sửa thông tin
              },
              icon: const Icon(Icons.edit),
              label: const Text('Chỉnh sửa thông tin'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                context.read<AuthBloc>().add(LoggedOut());
                // Đăng xuất
                Navigator.pushReplacementNamed(
                  context,
                  '/home',
                ); // hoặc xử lý logout BLoC nếu có
              },
              icon: const Icon(Icons.logout),
              label: const Text('Đăng xuất'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
