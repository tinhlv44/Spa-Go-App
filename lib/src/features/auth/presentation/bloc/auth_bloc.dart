import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spa_time_app/src/core/usecase/usecase.dart';
import '../../domain/usecases/login_google_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/logout_usecase.dart'; // 👉 Thêm usecase này
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUsecase registerUseCase;
  final LogoutUseCase logoutUseCase;
  final LoginGoogleUsecase loginGoogleUsecase;

  AuthBloc({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.loginGoogleUsecase,
  }) : super(AuthInitial()) {
    on<AppStarted>(_onAppStarted);
    on<LoggedIn>(_onLoggedIn);
    on<Register>(_onRegister);
    on<LoggedOut>(_onLoggedOut);
    on<AuthReset>((event, emit) => emit(AuthInitial()));
    on<ChangePasswordRequested>(_onChangePasswordRequested);
    on<GoogleLoggedIn>(_onGoogleLoggedIn);
  }

  /// Khi app khởi động, kiểm tra xem có token còn hạn không
  Future<void> _onAppStarted(AppStarted event, Emitter<AuthState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString('accessToken');
    final refreshToken = prefs.getString('refreshToken');
    final tokenExpiry = prefs.getInt('tokenExpiry');

    if (accessToken != null && refreshToken != null && tokenExpiry != null) {
      final now = DateTime.now().millisecondsSinceEpoch;

      Map<String, dynamic> decodedToken = JwtDecoder.decode(accessToken);

      final userId = decodedToken['sub'];
      final email = decodedToken['email'];
      final role = decodedToken['role'];

      if (now < tokenExpiry) {
        emit(AuthAuthenticated(userId, email ?? 'User', role));
        return;
      } else {
        // Token hết hạn
        await _clearTokens();
      }
    }
    emit(AuthUnauthenticated());
  }

  /// Xử lý đăng nhập
  Future<void> _onLoggedIn(LoggedIn event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final result = await loginUseCase(
        LoginParams(email: event.username, password: event.password),
      );

      await result.fold(
        (failure) async => emit(
          AuthUnauthenticated(error: "Sai username hoặc password", type: '2'),
        ),
        (loginResponse) async {
          // ✅ Lưu token và thông tin người dùng
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(
            'accessToken',
            loginResponse.tokens.accessToken,
          );
          await prefs.setString(
            'refreshToken',
            loginResponse.tokens.refreshToken,
          );
          await prefs.setString('username', event.username);

          // lưu thời gian hết hạn accessToken (1h)
          final expiryTime = DateTime.now()
              .add(const Duration(hours: 1))
              .millisecondsSinceEpoch;
          await prefs.setInt('tokenExpiry', expiryTime);

          emit(
            AuthAuthenticated(
              loginResponse.user.id,
              loginResponse.user.fullName,
              loginResponse.user.role,
            ),
          );
        },
      );
    } catch (e) {
      emit(AuthUnauthenticated(error: "Có lỗi xảy ra: $e", type: '2'));
    }
  }

  /// Xử lý đăng ký
  Future<void> _onRegister(Register event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final result = await registerUseCase(
        RegisterParams(
          email: event.username,
          password: event.password,
          name: event.name,
          phone: event.phone,
        ),
      );

      await result.fold(
        (failure) async =>
            emit(AuthUnauthenticated(error: "Không hợp lệ", type: '2')),
        (registerResponse) async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(
            'accessToken',
            registerResponse.tokens.accessToken,
          );
          await prefs.setString(
            'refreshToken',
            registerResponse.tokens.refreshToken,
          );
          await prefs.setString('username', event.username);

          final expiryTime = DateTime.now()
              .add(const Duration(hours: 1))
              .millisecondsSinceEpoch;
          await prefs.setInt('tokenExpiry', expiryTime);

          emit(
            AuthAuthenticated(
              registerResponse.user.id,
              registerResponse.user.fullName,
              registerResponse.user.role,
            ),
          );
        },
      );
    } catch (e) {
      emit(AuthUnauthenticated(error: "Có lỗi xảy ra: $e", type: '2'));
    }
  }

  /// Xử lý đăng xuất
  Future<void> _onLoggedOut(LoggedOut event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final refreshToken = prefs.getString('refreshToken');

      if (refreshToken != null) {
        await logoutUseCase(LogoutParams(refreshToken: refreshToken));
      }

      await _clearTokens();
      emit(AuthUnauthenticated());
    } catch (e) {
      await _clearTokens();
      emit(AuthUnauthenticated(error: "Có lỗi khi đăng xuất: $e"));
    }
  }

  /// Giả lập đổi mật khẩu
  Future<void> _onChangePasswordRequested(
    ChangePasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 2)); // giả lập API call
    if (event.oldPassword == '123456') {
      emit(ChangePasswordSuccess());
    } else {
      emit(ChangePasswordFailure('Đổi mật khẩu thất bại'));
    }
  }

  /// Xóa token khỏi local
  Future<void> _clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('accessToken');
    await prefs.remove('refreshToken');
    await prefs.remove('username');
    await prefs.remove('tokenExpiry');
  }

  Future<void> _onGoogleLoggedIn(
    GoogleLoggedIn event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final result = await loginGoogleUsecase(event.idToken);

      await result.fold(
        (failure) async {
          print(failure.message);
          emit(AuthUnauthenticated(error: "Google login thất bại", type: '2'));
        },

        (loginResponse) async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(
            'accessToken',
            loginResponse.tokens.accessToken,
          );
          await prefs.setString(
            'refreshToken',
            loginResponse.tokens.refreshToken,
          );

          final expiryTime = DateTime.now()
              .add(const Duration(hours: 1))
              .millisecondsSinceEpoch;
          await prefs.setInt('tokenExpiry', expiryTime);

          emit(
            AuthAuthenticated(
              loginResponse.user.id,
              loginResponse.user.fullName,
              loginResponse.user.role,
            ),
          );
        },
      );
    } catch (e) {
      emit(AuthUnauthenticated(error: "Lỗi: $e"));
    }
  }
}
