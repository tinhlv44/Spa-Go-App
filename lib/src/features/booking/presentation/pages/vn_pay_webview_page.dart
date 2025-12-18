import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/payment/payment_bloc.dart';
import '../bloc/payment/payment_event.dart';

class VnPayWebViewPage extends StatefulWidget {
  final String paymentUrl;
  final String bookingId;

  const VnPayWebViewPage({
    super.key,
    required this.paymentUrl,
    required this.bookingId,
  });

  @override
  State<VnPayWebViewPage> createState() => _VnPayWebViewPageState();
}

class _VnPayWebViewPageState extends State<VnPayWebViewPage> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            // 🔥 BẮT URL RETURN CỦA VNPAY
            if (request.url.contains('vnp_ResponseCode')) {
              Navigator.pop(context);

              context.read<PaymentBloc>().add(
                VnPayResultReceived(
                  bookingId: widget.bookingId,
                  success: false,
                ),
              );

              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse('https://www.google.com/'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thanh toán VNPAY')),
      body: WebViewWidget(controller: _controller),
    );
  }
}
