import 'package:flutter/material.dart';

class ManageStaffScreen extends StatelessWidget {
  const ManageStaffScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> staffList = [
      {'name': 'Nguyễn Văn A', 'position': 'Nhân viên massage'},
      {'name': 'Trần Thị B', 'position': 'Chuyên viên chăm sóc da'},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Quản lý nhân viên',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: staffList.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final staff = staffList[index];
                  return ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(staff['name']!),
                    subtitle: Text(staff['position']!),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.edit, color: Colors.blue),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                // Thêm nhân viên mới
              },
              icon: const Icon(Icons.add),
              label: const Text('Thêm nhân viên'),
            ),
          ],
        ),
      ),
    );
  }
}
