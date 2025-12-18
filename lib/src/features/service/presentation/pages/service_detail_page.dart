import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/service/service_bloc.dart';
import '../screens/service_detail_screen.dart';

class ServiceDetailPage extends StatefulWidget {
  final String serviceId;

  const ServiceDetailPage({super.key, required this.serviceId});

  @override
  State<ServiceDetailPage> createState() => _ServiceDetailPageState();
}

class _ServiceDetailPageState extends State<ServiceDetailPage> {
  @override
  void initState() {
    super.initState();
    context.read<ServiceBloc>().add(FetchService(id: widget.serviceId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServiceBloc, ServiceState>(
      builder: (context, state) {
        if (state is ServiceLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (state is ServiceLoaded) {
          return ServiceDetailScreen(service: state.service);
        } else if (state is ServiceError) {
          return Scaffold(
            body: Center(
              child: Text(
                'Lỗi tải dữ liệu',
                style: const TextStyle(color: Colors.red),
              ),
            ),
          );
        }
        return const Scaffold(body: Center(child: Text('Đang khởi tạo...')));
      },
    );
  }
}
