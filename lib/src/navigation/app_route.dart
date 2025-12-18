import 'package:flutter/material.dart';
import 'package:spa_time_app/screens/notification_screen.dart';
import 'package:spa_time_app/src/features/booking/data/models/booking_model.dart';
import 'package:spa_time_app/src/features/favorite/presentation/pages/favorite_screen.dart';
import 'package:spa_time_app/src/features/service/domain/entities/category.dart';
import 'package:spa_time_app/src/features/service/presentation/pages/service_detail_page.dart';
import 'package:spa_time_app/src/features/spa/presentation/pages/search_page.dart';
import '../features/auth/presentation/pages/change_password.dart';
import '../../main.dart';
import '../features/auth/presentation/pages/signup_screen.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/booking/presentation/pages/booking_detail_page.dart';
import '../features/booking/presentation/pages/booking_page.dart';
import '../features/booking/presentation/pages/vn_pay_webview_page.dart';
import '../features/service/domain/entities/service.dart';
import '../features/service/presentation/pages/category_service_page.dart';
import '../features/service/presentation/screens/combo_detail_screen.dart';
import '../features/service/presentation/screens/service_detail_screen.dart';
import 'bottom_nav_page.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const BottomNavPage());

      // case '/todo-detail':
      //   final id = settings.arguments as String;
      //   return MaterialPageRoute(
      //     builder: (_) => TodoDetailPage(todoId: id),
      //   );
      case '/login':
        return MaterialPageRoute(builder: (_) => LoginPage());
      case '/sign-up':
        return MaterialPageRoute(builder: (_) => SignupScreen());
      case '/change-password':
        return MaterialPageRoute(builder: (_) => ChangePassword());
      case '/home':
        return MaterialPageRoute(builder: (_) => BottomNavPage());
      case '/manager':
        return MaterialPageRoute(builder: (_) => ManagerScreen());
      case '/service':
        final args = settings.arguments;
        if (args == null || args is! Service) {
          throw Exception("Missing or invalid arguments for /service route");
        }
        final service = args;
        return MaterialPageRoute(
          builder: (_) => ServiceDetailScreen(service: service),
        );
      case '/service-detail':
        final args = settings.arguments;
        if (args == null || args is! String) {
          throw Exception("Missing or invalid arguments for /service route");
        }
        final service = args;
        return MaterialPageRoute(
          builder: (_) => ServiceDetailPage(serviceId: service),
        );
      case '/booking':
        final args = settings.arguments;
        if (args == null || args is! Service) {
          throw Exception("Missing or invalid arguments for /booking route");
        }
        final service = args;

        return MaterialPageRoute(builder: (_) => BookingPage(service: service));
      case '/booking-detail':
        final args = settings.arguments;
        if (args == null || args is! BookingModel) {
          throw Exception("Missing or invalid arguments for /booking route");
        }
        final booking = args;

        return MaterialPageRoute(
          builder: (_) => BookingDetailPage(booking: booking),
        );
      case '/search':
        return MaterialPageRoute(builder: (_) => SearchPage());
      case '/category':
        final args = settings.arguments;
        if (args == null || args is! Category) {
          throw Exception("Missing or invalid arguments for /category route");
        }
        return MaterialPageRoute(builder: (_) => CategoryPage(category: args));
      case '/notification':
        final args = settings.arguments;
        if (args == null || args is! String) {
          print(args);
          return MaterialPageRoute(builder: (_) => NotificationScreen());
        }
        final id = args;
        return MaterialPageRoute(builder: (_) => NotificationPage(userId: id));
      case '/favorites':
        return MaterialPageRoute(builder: (_) => FavoriteScreen());
      case '/vnpay':
        final args = settings.arguments;
        if (args == null || args is! String) {
          throw Exception("Missing or invalid arguments for /category route");
        }
        return MaterialPageRoute(
          builder: (_) => VnPayWebViewPage(paymentUrl: args, bookingId: 'okId'),
        );
      case '/combo-detail':
        // TODO: to screen
        final args = settings.arguments;
        if (args == null || args is! ComboModel) {
          throw Exception("Missing or invalid arguments for /booking route");
        }
        final service = args;
        return MaterialPageRoute(
          builder: (_) => ComboDetailScreen(combo: service),
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
