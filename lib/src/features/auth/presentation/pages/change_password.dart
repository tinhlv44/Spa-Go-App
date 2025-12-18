import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../widgets/custom_input.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final _formKey = GlobalKey<FormState>();

  final _oldPasswordController = TextEditingController();

  final _newPasswordController = TextEditingController();

  final _reNewPasswordController = TextEditingController();

  void _onChangePasswordRequested(BuildContext context) {
    // check local form validation trước
    if (_formKey.currentState?.validate() ?? false) {
      // gọi bloc để login với server
      context.read<AuthBloc>().add(
        ChangePasswordRequested(
          _oldPasswordController.text.trim(),
          _newPasswordController.text.trim(),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthBloc>().add(AuthReset());
    });
  }

  @override
  Widget build(BuildContext context) {
    // Regex cho mật khẩu (ít nhất 8 ký tự, gồm số, chữ thường, chữ hoa và ký tự đặc biệt)
    final RegExp passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~.,;:^%_+=<>?/-]).{8,}$',
    );

    String? validatePassword(String? value) {
      if (value == null || value.isEmpty) {
        return 'Vui lòng nhập mật khẩu';
      } else if (!passwordRegex.hasMatch(value)) {
        return 'Mật khẩu phải ≥8 ký tự, gồm chữ hoa, chữ thường, số và ký tự đặc biệt';
      }
      return null;
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) async {
            if (state is ChangePasswordSuccess) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Thành công')));
              await Future.delayed(
                const Duration(seconds: 3),
              ); // giả lập API call
              Navigator.pop(context);
            } else if (state is ChangePasswordFailure) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('state.message')));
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
                      label: "Mật khẩu cũ",
                      hint: "Nhập Mật khẩu cũ",
                      controller: _oldPasswordController,
                      //validator: validateEmail,
                      action: TextInputAction.next,
                      onChanged: (value) {},
                      errorText:
                          (authState is AuthUnauthenticated &&
                              authState.type == '1'
                          ? authState.error
                          : null),
                      obscureText: true,
                    ),
                    const SizedBox(height: 16),

                    // input password
                    CustomInput(
                      label: "Mật khẩu mới",
                      hint: "Nhập mật khẩu mới",
                      controller: _newPasswordController,
                      action: TextInputAction.next,
                      onChanged: (value) {},
                      obscureText: true,
                      validator: validatePassword,
                    ),
                    const SizedBox(height: 16),

                    // input password
                    CustomInput(
                      label: "Nhập lại mật khẩu mới",
                      hint: "Nhập lại mật khẩu mới",
                      controller: _reNewPasswordController,
                      action: TextInputAction.done,
                      obscureText: true,
                      onFieldSubmitted: (_) =>
                          _onChangePasswordRequested(context),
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

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () => _onChangePasswordRequested(context),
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
                                'Đổi mật khẩu',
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
