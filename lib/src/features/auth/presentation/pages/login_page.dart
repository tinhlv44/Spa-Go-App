import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../widgets/custom_input.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _userController = TextEditingController();

  final _passController = TextEditingController();
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    serverClientId:
        '123583738244-kmdbpq49tph5pj94h4cv5d3pa2h93vb6.apps.googleusercontent.com', // Web client ID
  );
  void _onLogin(BuildContext context) {
    // check local form validation trước
    if (_formKey.currentState?.validate() ?? false) {
      // gọi bloc để login với server
      context.read<AuthBloc>().add(
        LoggedIn(_userController.text.trim(), _passController.text.trim()),
      );
    }
  }

  void _onLoginGoogle(BuildContext context) async {
    // try {
    //   final googleUser = await _googleSignIn.signIn();
    //   if (googleUser == null) {
    //     // Người dùng hủy đăng nhập
    //     return;
    //   }

    //   final googleAuth = await googleUser.authentication;
    //   final idToken = googleAuth.idToken;

    //   if (idToken != null) {
    //     context.read<AuthBloc>().add(GoogleLoggedIn(idToken));
    //   }
    // } catch (e) {
    //   print('Google Sign-In lỗi: $e');
    // }
  }

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthReset());
  }

  @override
  Widget build(BuildContext context) {
    // Regex cho email
    // final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    // String? validateEmail(String? value) {
    //   if (value == null || value.isEmpty) {
    //     return 'Vui lòng nhập email';
    //   } else if (!emailRegex.hasMatch(value)) {
    //     return 'Email không hợp lệ';
    //   }
    //   return null;
    // }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Material(
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              if (state.role == "manager") {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/manager',
                  (_) => false,
                );
              } else {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/home',
                  (_) => false,
                );
              }
            }
          },
          builder: (context, authState) {
            final isLoading = authState is AuthLoading;

            return Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 6),

                    Align(
                      alignment: Alignment.topLeft,

                      child: IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: Colors.grey,
                          size: 40,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    const SizedBox(height: 4),

                    _buildImage(),
                    const SizedBox(height: 30),

                    // input username
                    CustomInput(
                      label: "Email",
                      hint: "Nhập email",
                      controller: _userController,
                      //validator: validateEmail,
                      action: TextInputAction.next,
                      onChanged: (value) {},
                      errorText:
                          (authState is AuthUnauthenticated &&
                              authState.type == '1'
                          ? authState.error
                          : null),
                    ),
                    const SizedBox(height: 16),

                    // input password
                    CustomInput(
                      label: "Mật khẩu",
                      hint: "Nhập mật khẩu",
                      controller: _passController,
                      action: TextInputAction.done,
                      onChanged: (value) {},
                      obscureText: true,
                      onFieldSubmitted: (_) => _onLogin(context),
                    ),

                    if (authState is AuthUnauthenticated &&
                        authState.type == '2')
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          authState.error!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => Navigator.pushReplacementNamed(
                          context,
                          '/change-password',
                        ),
                        child: const Text(
                          "Quên mật khẩu?",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // nút đăng nhập
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : () => _onLogin(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                'Đăng nhập',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 20),
                    _buildAccountText(),
                    const SizedBox(height: 20),

                    // Nút đăng nhập Google
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton.icon(
                        onPressed: () => _onLoginGoogle(context),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          side: BorderSide(color: Colors.grey.shade400),
                          backgroundColor: Colors.white,
                        ),
                        icon: SvgPicture.asset(
                          'assets/images/google_logo.svg',
                          width: 24,
                          height: 24,
                        ),
                        label: const Text(
                          "Đăng nhập với Google",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildImage() {
    return SizedBox(
      height: 120,
      child: SvgPicture.asset(
        'assets/images/logo.svg',
        width: 120,
        height: 120,
      ),
    );
  }

  Widget _buildAccountText() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Bạn chưa có tài khoản?",
          style: TextStyle(color: Colors.grey[700]),
        ),
        const SizedBox(width: 5),
        GestureDetector(
          onTap: () => Navigator.pushReplacementNamed(context, '/sign-up'),
          child: const Text(
            "Đăng ký",
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
