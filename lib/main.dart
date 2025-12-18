import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:spa_time_app/screens/manager/manaferbottom_screen.dart';
import 'package:spa_time_app/src/features/booking/presentation/bloc/booking/booking_event.dart';
import 'package:spa_time_app/src/features/booking/presentation/bloc/booking_slot/booking_slot_bloc.dart';
import 'package:spa_time_app/src/features/booking/presentation/bloc/payment/payment_bloc.dart';
import 'package:spa_time_app/src/features/favorite/presentation/bloc/favorite/favorite_bloc.dart';
import 'package:spa_time_app/src/features/rating/presentation/bloc/review_bloc.dart';
import 'package:spa_time_app/src/features/service/presentation/bloc/banner/banner_service_bloc.dart';
import 'package:spa_time_app/src/features/service/presentation/bloc/search/search_bloc.dart';
import 'package:spa_time_app/src/features/service/presentation/bloc/service/service_bloc.dart';
import 'package:spa_time_app/src/features/service/presentation/bloc/service_by_category/service_by_category_bloc.dart';
import 'package:spa_time_app/src/features/spa/presentation/bloc/button_show_sheet.dart';
import 'package:spa_time_app/src/features/spa/presentation/bloc/map_bloc.dart';
import 'package:spa_time_app/src/features/staff/presentation/bloc/staff/staff_bloc.dart';
import 'package:spa_time_app/theme/app_theme.dart';

import 'deep_link.dart';
import 'injection_container.dart';
import 'src/app/presentation/pages/splash_screen.dart';
import 'src/features/auth/presentation/bloc/auth_bloc.dart';
import 'src/features/auth/presentation/bloc/auth_event.dart';
import 'src/features/booking/presentation/bloc/booking/booking_bloc.dart';
import 'src/features/rating/presentation/bloc/rv_submitting/rv_sb_bloc.dart';
import 'src/features/rating/presentation/bloc/view_rv.dart/view_rv_bloc.dart';
import 'src/features/service/presentation/bloc/service_recommend/service_recommend_bloc.dart';
import 'src/features/service/presentation/bloc/services/services_bloc.dart';
import 'src/navigation/app_route.dart';

import 'package:app_links/app_links.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Khởi tạo các dependency của GetIt
  await initGetit();

  // Khởi tạo dữ liệu cho locale "vi"
  await initializeDateFormatting('vi', null);
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) =>
              sl<AuthBloc>()..add(AppStarted()), // Dispatch ngay khi tạo
        ),
        BlocProvider<StaffBloc>(create: (_) => sl<StaffBloc>()),
        BlocProvider<BookingBloc>(
          create: (_) => sl<BookingBloc>()..add(GetBookingsByUserEvent()),
        ),
        BlocProvider<BookingSlotBloc>(create: (_) => sl<BookingSlotBloc>()),
        BlocProvider<ServiceBloc>(create: (_) => sl<ServiceBloc>()),
        BlocProvider<SearchBloc>(create: (_) => sl<SearchBloc>()),
        BlocProvider<BannerServiceBloc>(create: (_) => sl<BannerServiceBloc>()),
        BlocProvider<ServicesBloc>(
          create: (_) => sl<ServicesBloc>()..add(FetchServices()),
        ),
        BlocProvider<ServiceByCategoryBloc>(
          create: (_) => sl<ServiceByCategoryBloc>(),
        ),
        BlocProvider<ServiceRecommendBloc>(
          create: (_) => sl<ServiceRecommendBloc>(),
        ),
        BlocProvider<PaymentBloc>(create: (_) => sl<PaymentBloc>()),
        BlocProvider<FavoriteBloc>(create: (_) => sl<FavoriteBloc>()),
        BlocProvider<ReviewBloc>(create: (_) => sl<ReviewBloc>()),
        BlocProvider<ReviewSubmitBloc>(create: (_) => sl<ReviewSubmitBloc>()),
        BlocProvider<ViewReviewBloc>(create: (_) => sl<ViewReviewBloc>()),
        BlocProvider<MapBloc>(create: (_) => sl<MapBloc>()),
        BlocProvider<SheetCubit>(create: (_) => sl<SheetCubit>()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    DeepLinkHandler.init(context);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spa Go App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: '/',
      home: const SplashScreen(), // Chạy SplashScreen đầu tiên
    );
  }
}

class ManagerScreen extends StatefulWidget {
  const ManagerScreen({super.key});

  @override
  State<ManagerScreen> createState() => _ManagerScreenState();
}

class _ManagerScreenState extends State<ManagerScreen> {
  @override
  Widget build(BuildContext context) {
    return ManagerBottomTabPage();
  }
}
