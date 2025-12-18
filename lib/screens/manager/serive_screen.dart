import 'package:flutter/material.dart';

class ManageServicesScreen extends StatelessWidget {
  const ManageServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> services = [
      {'name': 'Massage body', 'price': '300,000đ'},
      {'name': 'Chăm sóc da mặt', 'price': '250,000đ'},
      {'name': 'Cắt tóc', 'price': '150,000đ'},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Quản lý dịch vụ',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: services.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final service = services[index];
                  return ListTile(
                    title: Text(service['name']!),
                    subtitle: Text('Giá: ${service['price']}'),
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
                // Thêm dịch vụ mới
              },
              icon: const Icon(Icons.add),
              label: const Text('Thêm dịch vụ'),
            ),
          ],
        ),
      ),
    );
  }
}
