import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spa_time_app/src/features/auth/presentation/bloc/auth_event.dart';
import 'package:spa_time_app/theme/app_colors.dart';
import 'package:spa_time_app/widgets/custom_input.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_state.dart';
//import 'package:flutter_to_do_list/const/colors.dart';
//import 'package:flutter_to_do_list/data/auth_data.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  final _confirmPassController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }

  void _onSignUp(BuildContext context) {
    // check local form validation trước
    if (_formKey.currentState?.validate() ?? false) {
      // gọi bloc để sign với server
      context.read<AuthBloc>().add(
        Register(
          _emailController.text.trim(),
          _passController.text.trim(),
          _nameController.text.trim(),
          _phoneController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Regex cho email
    final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    // Regex cho mật khẩu (ít nhất 8 ký tự, gồm số, chữ thường, chữ hoa và ký tự đặc biệt)
    final RegExp passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~.,;:^%_+=<>?/-]).{8,}$',
    );
    String? validateEmail(String? value) {
      if (value == null || value.isEmpty) {
        return 'Vui lòng nhập email.';
      }
      if (!emailRegex.hasMatch(value)) {
        return 'Email không hợp lệ.';
      }
      return null;
    }

    String? validatePassword(String? value) {
      if (value == null || value.isEmpty) {
        return 'Vui lòng nhập mật khẩu.';
      }
      if (value.contains(' ')) return 'Mật khẩu không được chứa khoảng trắng';
      if (!passwordRegex.hasMatch(value)) {
        return 'Mật khẩu phải ≥8 ký tự, gồm chữ hoa, chữ thường, số và ký tự đặc biệt.';
      }
      return null;
    }

    String? validateConfirmPassword(String? value) {
      if (value != _passController.text) return 'Xác nhận mật khẩu không khớp';
      return null;
    }

    String? validateName(String? value) {
      if (value == null || value.isEmpty) {
        return 'Vui lòng nhập họ và tên.';
      } else if (value.length < 3) {
        return 'Họ và tên phải có tối thiểu 3 ký tự.';
      }
      return null;
    }

    String? validatePhone(String? value) {
      if (value == null || value.isEmpty) {
        return 'Vui lòng nhập số điện thoại';
      } else if (value.length != 10 || value.length != 11) {
        return 'Số điện thoại phải có 10 hoặc 11 số';
      }
      return null;
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: MultiBlocListener(
          listeners: [
            BlocListener<AuthBloc, AuthState>(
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
            ),
          ],
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, authState) {
              final isLoading = authState is AuthLoading;
              return SingleChildScrollView(
                child: Form(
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
                        const SizedBox(height: 10),

                        // input username
                        CustomInput(
                          label: "Họ và tên",
                          hint: "Nhập họ và tên",
                          controller: _nameController,
                          action: TextInputAction.next,
                          onChanged: (value) {},
                          validator: validateName,
                        ),
                        const SizedBox(height: 16),

                        CustomInput(
                          label: "Số điện thoại",
                          hint: "Nhập số điện thoại",
                          controller: _phoneController,
                          action: TextInputAction.next,
                          onChanged: (value) {},
                          //validator: validatePhone,
                          errorText:
                              (authState is AuthUnauthenticated &&
                                  authState.type == '1'
                              ? authState.error
                              : null),
                        ),
                        const SizedBox(height: 16),

                        CustomInput(
                          label: "Email",
                          hint: "Nhập email",
                          controller: _emailController,
                          action: TextInputAction.next,
                          onChanged: (value) {},
                          validator: validateEmail,
                          errorText:
                              (authState is AuthUnauthenticated &&
                                  authState.type == '1'
                              ? authState.error
                              : null),
                        ),
                        const SizedBox(height: 16),

                        CustomInput(
                          label: "Mật khẩu",
                          hint: "Nhập mật khẩu",
                          controller: _passController,
                          action: TextInputAction.next,
                          onChanged: (value) {},
                          validator: validatePassword,
                          inputFormatters: [
                            FilteringTextInputFormatter.deny(RegExp(r"\s")),
                          ],
                        ),
                        const SizedBox(height: 16),

                        CustomInput(
                          label: "Xác nhận mật khẩu",
                          hint: "Xác nhận mật khẩu",
                          controller: _confirmPassController,
                          action: TextInputAction.done,
                          onChanged: (value) {},
                          validator: validateConfirmPassword,
                          inputFormatters: [
                            FilteringTextInputFormatter.deny(RegExp(r"\s")),
                          ],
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
                        const SizedBox(height: 16),

                        // nút đăng nhập
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: isLoading
                                ? null
                                : () => _onSignUp(context),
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
                                    'Đăng ký',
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
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildAccountText() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Bạn đã có tài khoản?", style: TextStyle(color: Colors.grey[700])),
        const SizedBox(width: 5),
        GestureDetector(
          onTap: () => Navigator.pushReplacementNamed(context, '/login'),
          child: const Text(
            "Đăng nhập",
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
