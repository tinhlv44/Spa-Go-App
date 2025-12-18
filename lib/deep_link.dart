import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'src/features/booking/presentation/bloc/payment/payment_bloc.dart';
import 'src/features/booking/presentation/bloc/payment/payment_event.dart';

class DeepLinkHandler {
  static final AppLinks _appLinks = AppLinks();
  static StreamSubscription<Uri>? _sub;

  static void init(BuildContext context) {
    // Lắng nghe khi app đang mở
    _sub = _appLinks.uriLinkStream.listen(
      (uri) {
        _handleUri(uri, context);
      },
      onError: (err) {
        debugPrint('Deep link error: $err');
      },
    );

    // Khi app mở từ trạng thái kill
    _appLinks.getInitialLink().then((uri) {
      if (uri != null) {
        _handleUri(uri, context);
      }
    });
  }

  static void _handleUri(Uri uri, BuildContext context) {
    if (uri.scheme != 'myapp') return;
    if (uri.host != 'payment-return') return;

    final status = uri.queryParameters['status'];
    final bookingId = uri.queryParameters['bookingId'];
    final code = uri.queryParameters['code'];

    if (status == 'success' && bookingId != null) {
      context.read<PaymentBloc>().add(
        PaymentSuccessEvent(bookingId: bookingId),
      );
    } else {
      context.read<PaymentBloc>().add(
        PaymentFailedEvent(bookingId: bookingId, errorCode: code),
      );
    }
  }

  static void dispose() {
    _sub?.cancel();
  }
}
