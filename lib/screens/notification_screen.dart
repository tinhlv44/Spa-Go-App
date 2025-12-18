import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../src/core/dio/api_client.dart';
import '../theme/app_colors.dart';
import 'package:equatable/equatable.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object?> get props => [];
}

class LoadNotifications extends NotificationEvent {
  final String userId;
  const LoadNotifications(this.userId);
}

abstract class NotificationState extends Equatable {
  const NotificationState();

  @override
  List<Object?> get props => [];
}

class NotificationInitial extends NotificationState {}

class NotificationLoading extends NotificationState {}

class NotificationLoaded extends NotificationState {
  final List<NotificationItem> notifications;
  const NotificationLoaded(this.notifications);

  @override
  List<Object?> get props => [notifications];
}

class NotificationError extends NotificationState {
  final String message;
  const NotificationError(this.message);

  @override
  List<Object?> get props => [message];
}

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  Timer? _timer;
  List<NotificationItem> _oldData = [];

  NotificationBloc() : super(NotificationInitial()) {
    on<LoadNotifications>(_onLoadNotifications);
  }

  Future<void> _onLoadNotifications(
    LoadNotifications event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoading());

    // start polling
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 5), (_) async {
      try {
        final response = await ApiClient.instance.request(
          () =>
              ApiClient.instance.dio.get('/notifications/user/${event.userId}'),
        );

        // giả sử BaseResponse.data trả về List<Map<String,dynamic>>
        final data = response.data as List<dynamic>;
        final notifications = data
            .map(
              (e) => NotificationItem(
                title: e['title'],
                message: e['message'],
                timeAgo: e['timeAgo'],
                type: e['type'] ?? 'system',
              ),
            )
            .toList();

        // chỉ emit khi data thay đổi
        if (!listEquals(notifications, _oldData)) {
          _oldData = notifications;
          emit(NotificationLoaded(notifications));
        }
      } catch (e) {
        emit(NotificationError(e.toString()));
      }
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}

class NotificationPage extends StatelessWidget {
  final String userId;

  const NotificationPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotificationBloc()..add(LoadNotifications(userId)),
      child: BlocBuilder<NotificationBloc, NotificationState>(
        builder: (context, state) {
          if (state is NotificationLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NotificationLoaded) {
            return NotificationScreen(notifications: state.notifications);
          } else if (state is NotificationError) {
            return Center(child: Text(state.message));
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}

class NotificationScreen extends StatelessWidget {
  final List<NotificationItem> notifications;

  const NotificationScreen({super.key, this.notifications = const []});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông báo"),
        backgroundColor: AppColors.primary,
      ),
      body: notifications.isEmpty
          ? const Center(child: Text("Không có thông báo"))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: notifications.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = notifications[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.notifications,
                      color: AppColors.primary,
                    ),
                    title: Text(item.title),
                    subtitle: Text(item.message),
                    trailing: Text(
                      item.timeAgo,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    onTap: () {
                      // TODO: xử lý khi nhấn thông báo
                    },
                  ),
                );
              },
            ),
    );
  }
}

class NotificationItem {
  final String title;
  final String message;
  final String timeAgo;
  final String type;

  NotificationItem({
    required this.title,
    required this.message,
    required this.timeAgo,
    this.type = "system",
  });
}
