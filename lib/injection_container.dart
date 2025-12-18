import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:spa_time_app/src/features/booking/domain/usecases/create_payment.dart';
import 'package:spa_time_app/src/features/booking/domain/usecases/get_booking_by_user.dart';
import 'package:spa_time_app/src/features/booking/domain/usecases/handle_result.dart';
import 'package:spa_time_app/src/features/booking/presentation/bloc/booking_slot/booking_slot_bloc.dart';
import 'package:spa_time_app/src/features/booking/presentation/bloc/payment/payment_bloc.dart';
import 'package:spa_time_app/src/features/favorite/data/datasources/favorite_remote_data_source.dart';
import 'package:spa_time_app/src/features/favorite/data/repositories/favorite_repository_impl.dart';
import 'package:spa_time_app/src/features/favorite/domain/usecases/add_favorite.dart';
import 'package:spa_time_app/src/features/favorite/domain/usecases/get_favorites.dart';
import 'package:spa_time_app/src/features/favorite/domain/usecases/remove_favorite.dart';
import 'package:spa_time_app/src/features/favorite/presentation/bloc/favorite/favorite_bloc.dart';
import 'package:spa_time_app/src/features/rating/data/datasources/review_remote_data_source.dart';
import 'package:spa_time_app/src/features/rating/data/repositories/review_repository_impl.dart';
import 'package:spa_time_app/src/features/rating/domain/usecases/review_usecases.dart';
import 'package:spa_time_app/src/features/rating/domain/usecases/view_rv_usecases.dart';
import 'package:spa_time_app/src/features/rating/presentation/bloc/review_bloc.dart';
import 'package:spa_time_app/src/features/service/data/datasources/service_remote_datasource.dart';
import 'package:spa_time_app/src/features/service/domain/repositories/service_repository.dart';
import 'package:spa_time_app/src/features/service/domain/usecases/get_banner_services.dart';
import 'package:spa_time_app/src/features/service/domain/usecases/get_services_by_category_usecase.dart';
import 'package:spa_time_app/src/features/service/domain/usecases/get_services_usecase.dart';
import 'package:spa_time_app/src/features/service/presentation/bloc/banner/banner_service_bloc.dart';
import 'package:spa_time_app/src/features/service/presentation/bloc/search/search_bloc.dart';
import 'package:spa_time_app/src/features/service/presentation/bloc/service/service_bloc.dart';
import 'package:spa_time_app/src/features/service/presentation/bloc/service_by_category/service_by_category_bloc.dart';
import 'package:spa_time_app/src/features/staff/data/datasources/staff_remote_datasource.dart';
import 'package:spa_time_app/src/features/staff/data/repositories/staff_repository_impl.dart';
import 'package:spa_time_app/src/features/staff/domain/repositories/staff_repository.dart';
import 'package:spa_time_app/src/features/staff/domain/usecases/get_staffs_by_serviceid.dart';
import 'package:spa_time_app/src/features/staff/presentation/bloc/staff/staff_bloc.dart';

import 'src/core/dio/api_client.dart';
import 'src/features/auth/data/datasources/auth_remote_datasource.dart';
import 'src/features/auth/data/datasources/google_login_service.dart';
import 'src/features/auth/data/repositories/auth_repository_impl.dart';
import 'src/features/auth/domain/repositories/auth_repository.dart';
import 'src/features/auth/domain/usecases/login_google_usecase.dart';
import 'src/features/auth/domain/usecases/login_usecase.dart';
import 'src/features/auth/domain/usecases/logout_usecase.dart';
import 'src/features/auth/domain/usecases/register_usecase.dart';
import 'src/features/auth/presentation/bloc/auth_bloc.dart';
import 'src/features/booking/data/datasources/booking_remote_datasource.dart';
import 'src/features/booking/data/repositories/booking_repository_impl.dart';
import 'src/features/booking/domain/repositories/booking_repository.dart';
import 'src/features/booking/domain/repositories/booking_slot_repository.dart';
import 'src/features/booking/domain/usecases/cancel_booking.dart';
import 'src/features/booking/domain/usecases/create_booking.dart';
import 'src/features/booking/presentation/bloc/booking/booking_bloc.dart';
import 'src/features/favorite/domain/repositories/favorite_repository.dart';
import 'src/features/rating/domain/repositories/rating_repositories.dart';
import 'src/features/rating/presentation/bloc/rv_submitting/rv_sb_bloc.dart';
import 'src/features/rating/presentation/bloc/view_rv.dart/view_rv_bloc.dart';
import 'src/features/service/data/repositories/service_repository_impl.dart';
import 'src/features/service/domain/usecases/get_recommend.dart';
import 'src/features/service/domain/usecases/get_service_usecase.dart';
import 'src/features/service/domain/usecases/recommend_services.dart';
import 'src/features/service/domain/usecases/search_services.dart';
import 'src/features/service/presentation/bloc/service_recommend/service_recommend_bloc.dart';
import 'src/features/service/presentation/bloc/services/services_bloc.dart';
import 'src/features/spa/data/repositories/spa_repository_impl.dart';
import 'src/features/spa/domain/repositories/spa_repository.dart';
import 'src/features/spa/domain/usecases/get_near_by_spa_usecase.dart';
import 'src/features/spa/presentation/bloc/button_show_sheet.dart';
import 'src/features/spa/presentation/bloc/map_bloc.dart';

final sl = GetIt.instance;

Future<void> initGetit() async {
  // 1) Dio
  sl.registerLazySingleton<Dio>(() => ApiClient.instance.dio);

  // 2) Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<BookingRemoteDataSource>(
    () => BookingRemoteDataSourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<ServiceRemoteDataSource>(
    () => ServiceRemoteDataSourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<FavoriteRemoteDataSource>(
    () => FavoriteRemoteDataSourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<ReviewRemoteDataSource>(
    () => ReviewRemoteDataSourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<GoogleLoginService>(
    () => GoogleLoginService(sl<Dio>()),
  );
  sl.registerLazySingleton<StaffRemoteDataSource>(
    () => StaffRemoteDataSourceImpl(sl<Dio>()),
  );
  // 3) Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      sl<AuthRemoteDataSource>(),
      sl<GoogleLoginService>(),
    ),
  );
  sl.registerLazySingleton<BookingRepository>(
    () => BookingRepositoryImpl(sl<BookingRemoteDataSource>()),
  );
  sl.registerLazySingleton<SpaRepository>(() => SpaRepositoryImpl());
  sl.registerLazySingleton<ServiceRepository>(
    () => ServiceRepositoryImpl(sl<ServiceRemoteDataSource>()),
  );
  sl.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(sl<FavoriteRemoteDataSource>()),
  );
  sl.registerLazySingleton<ReviewRepository>(
    () => ReviewRepositoryImpl(sl<ReviewRemoteDataSource>()),
  );
  sl.registerLazySingleton<BookingSlotRepository>(
    () => MockBookingSlotRepository(),
  );
  sl.registerLazySingleton<StaffRepository>(
    () => StaffRepositoryImpl(sl<StaffRemoteDataSource>()),
  );
  // 4) Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => RegisterUsecase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => LogoutUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => LoginGoogleUsecase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => CreateBooking(sl<BookingRepository>()));
  sl.registerLazySingleton(() => GetBookingByUser(sl<BookingRepository>()));
  sl.registerLazySingleton(() => CancelBookingUsecase(sl<BookingRepository>()));
  sl.registerLazySingleton(() => GetNearbySpaUseCase(sl<SpaRepository>()));
  sl.registerLazySingleton(() => GetServiceUsecase(sl<ServiceRepository>()));
  sl.registerLazySingleton(() => GetServicesUsecase(sl<ServiceRepository>()));
  sl.registerLazySingleton(
    () => GetServicesByCategoryUsecase(sl<ServiceRepository>()),
  );
  sl.registerLazySingleton(() => GetRecommendUsecase(sl<ServiceRepository>()));
  sl.registerLazySingleton(
    () => SearchServicesUseCase(sl<ServiceRepository>()),
  );
  sl.registerLazySingleton(
    () => RecommendServicesUseCase(sl<ServiceRepository>()),
  );
  sl.registerLazySingleton(() => GetBannerServices(sl<ServiceRepository>()));
  sl.registerLazySingleton(() => GetFavoritesUseCase(sl<FavoriteRepository>()));
  sl.registerLazySingleton(() => AddFavoriteUseCase(sl<FavoriteRepository>()));
  sl.registerLazySingleton(
    () => RemoveFavoriteUseCase(sl<FavoriteRepository>()),
  );
  sl.registerLazySingleton(() => CreateReviewUseCase(sl<ReviewRepository>()));
  sl.registerLazySingleton(() => DeleteReviewUseCase(sl<ReviewRepository>()));
  sl.registerLazySingleton(() => UpdateReviewUseCase(sl<ReviewRepository>()));
  sl.registerLazySingleton(() => GetReviewsUseCase(sl<ReviewRepository>()));
  sl.registerLazySingleton(() => ViewReviewUseCase(sl<ReviewRepository>()));
  sl.registerLazySingleton(() => GetStaffsByServiceid(sl<StaffRepository>()));
  sl.registerLazySingleton(() => CreatePayment(sl<BookingRepository>()));
  sl.registerLazySingleton(() => VerifyPayment(sl<BookingRepository>()));

  // 5) Blocs / Cubits
  sl.registerFactory(
    () => AuthBloc(
      loginUseCase: sl<LoginUseCase>(),
      registerUseCase: sl<RegisterUsecase>(),
      logoutUseCase: sl<LogoutUseCase>(),
      loginGoogleUsecase: sl<LoginGoogleUsecase>(),
    ),
  );
  sl.registerFactory(
    () => ServiceBloc(getServiceUseCase: sl<GetServiceUsecase>()),
  );
  sl.registerFactory(
    () => ServicesBloc(getServicesUseCase: sl<GetServicesUsecase>()),
  );
  sl.registerFactory(
    () => ServiceByCategoryBloc(
      getServicesByCategoryUsecase: sl<GetServicesByCategoryUsecase>(),
    ),
  );
  sl.registerFactory(
    () => ServiceRecommendBloc(getRecommendUsecase: sl<GetRecommendUsecase>()),
  );
  sl.registerFactory(
    () => BookingBloc(
      createBooking: sl<CreateBooking>(),
      getBookingByUser: sl<GetBookingByUser>(),
      cancelBookingUsecase: sl<CancelBookingUsecase>(),
    ),
  );
  sl.registerFactory(
    () => PaymentBloc(
      createPayment: sl<CreatePayment>(),
      verifyPayment: sl<VerifyPayment>(),
    ),
  );
  sl.registerFactory(() => BookingSlotBloc(sl<BookingSlotRepository>()));
  sl.registerFactory(() => MapBloc(sl<GetNearbySpaUseCase>()));
  sl.registerFactory(
    () => FavoriteBloc(
      addFavoriteUseCase: sl<AddFavoriteUseCase>(),
      getFavoritesUseCase: sl<GetFavoritesUseCase>(),
      removeFavoriteUseCase: sl<RemoveFavoriteUseCase>(),
    ),
  );
  sl.registerFactory(
    () => ReviewBloc(
      createReviewUseCase: sl<CreateReviewUseCase>(),
      deleteReviewUseCase: sl<DeleteReviewUseCase>(),
      updateReviewUseCase: sl<UpdateReviewUseCase>(),
      getReviewsUseCase: sl<GetReviewsUseCase>(),
    ),
  );
  sl.registerFactory(
    () => SearchBloc(
      searchServicesUseCase: sl<SearchServicesUseCase>(),
      recommendServicesUseCase: sl<RecommendServicesUseCase>(),
    ),
  );
  sl.registerFactory(
    () => BannerServiceBloc(getBannerServices: sl<GetBannerServices>()),
  );
  sl.registerFactory(
    () => ReviewSubmitBloc(createReviewUsecase: sl<CreateReviewUseCase>()),
  );
  sl.registerFactory(
    () => ViewReviewBloc(viewReviewUsecase: sl<ViewReviewUseCase>()),
  );
  sl.registerFactory(
    () => StaffBloc(getStaffsByServiceid: sl<GetStaffsByServiceid>()),
  );
  sl.registerLazySingleton(() => SheetCubit());
}
