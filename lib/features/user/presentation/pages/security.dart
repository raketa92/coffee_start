import 'dart:math';

import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/presentation/bloc/remote/auth/auth_bloc.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/domain/entities/user.dart';
import 'package:coffee_start/features/user/presentation/bloc/remote/user/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});

  @override
  State<SecurityPage> createState() => _SecurityPageState();
}

class _SecurityPageState extends State<SecurityPage> {
  final _passwordFormKey = GlobalKey<FormState>();
  final _phoneFormKey = GlobalKey<FormState>();
  final _emailFormKey = GlobalKey<FormState>();

  final _passwordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  bool isChangingPassword = false;
  bool isVerifyingPassword = false;
  bool isChangingPhone = false;
  bool isVerifyingPhone = false;
  bool isChangingEmail = false;
  bool isVerifyingEmail = false;

  UserEntity? _lastUser;

  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    authState.maybeWhen(
      authenticated: (user) {
        _lastUser = user;
        _emailController.text = user.email;
        _phoneController.text = user.phone;
      },
      orElse: () {},
    );
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void savePasswordChanges() {
    if (_passwordFormKey.currentState!.validate()) {
      final authState = context.read<AuthBloc>().state;
      authState.maybeWhen(
        authenticated: (user) {
          final dto = UpdatePasswordDto(
            userGuid: user.guid,
            password: _newPasswordController.text,
            oldPassword: _passwordController.text,
          );
          context.read<UserBloc>().add(UserEvent.updatePassword(dto));
        },
        orElse: () {},
      );
    }
  }

  void savePhoneChanges() {
    if (_phoneFormKey.currentState!.validate()) {
      final authState = context.read<AuthBloc>().state;
      authState.maybeWhen(
        authenticated: (user) {
          final dto = UpdatePhoneDto(
            userGuid: user.guid,
            phone: _phoneController.text,
          );
          context.read<UserBloc>().add(UserEvent.updatePhone(dto));

          final updatedUser = user.copyWith(phone: _phoneController.text);
          context.read<AuthBloc>().add(AuthEvent.setUser(updatedUser));
        },
        orElse: () {},
      );
    }
  }

  void saveEmailChanges() {
    if (_emailFormKey.currentState!.validate()) {
      final authState = context.read<AuthBloc>().state;
      authState.maybeWhen(
        authenticated: (user) {
          final dto = UpdateEmailDto(
            userGuid: user.guid,
            email: _emailController.text,
          );
          context.read<UserBloc>().add(UserEvent.updateEmail(dto));
        },
        orElse: () {},
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAuthLoading = context.select<AuthBloc, bool>(
      (b) => b.state.maybeWhen(loading: () => true, orElse: () => false),
    );
    final isUserLoading = context.select<UserBloc, bool>(
      (b) => b.state.maybeWhen(loading: () => true, orElse: () => false),
    );
    final isLoading = isAuthLoading || isUserLoading;

    return MultiBlocListener(
      listeners: [
        BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            state.maybeWhen(
              authenticated: (user) {
                _lastUser = user;
                setState(() {
                  isVerifyingEmail = false;
                  _otpController.clear();
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Updated successfully')),
                );
              },
              error: (msg) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(msg)),
                );
              },
              orElse: () {},
            );
          },
        ),
        BlocListener<UserBloc, UserState>(
          listener: (context, state) {
            state.maybeWhen(
              emailUpdateRequested: () {
                setState(() {
                  isChangingEmail = false;
                  isVerifyingEmail = true;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Verification code sent')),
                );
              },
              error: (error) {
                setState(() {
                  isVerifyingEmail = false;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(error)),
                );
              },
              orElse: () {},
            );
          },
        ),
      ],
      child: BlocBuilder<AuthBloc, AuthState>(
        buildWhen: (prev, next) => next.maybeWhen(
          authenticated: (_) => true,
          orElse: () => false,
        ),
        builder: (context, state) {
          final user = state.maybeWhen(
            authenticated: (u) => u,
            orElse: () => _lastUser,
          );

          if (user == null) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          return Stack(
            children: [
              _buildSecurityPage(user, isLoading),
              if (isLoading)
                IgnorePointer(
                  ignoring: false,
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.25),
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSecurityPage(UserEntity user, bool isLoading) {
    return Scaffold(
      appBar: AppBar(title: const Text("Security")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text("Password",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            if (!isChangingPassword)
              ListTile(
                title: const Text("********"),
                trailing: TextButton(
                  onPressed: isLoading
                      ? null
                      : () => setState(() => isChangingPassword = true),
                  child: const Text("Change"),
                ),
              ),
            if (isChangingPassword) ...[
              Form(
                key: _passwordFormKey,
                child: Column(
                  children: [
                    _buildTextField("Old Password", _passwordController,
                        obscureText: true,
                        isPassword: true,
                        validator: validateRequiredField,
                        enabled: !isLoading),
                    _buildTextField("New Password", _newPasswordController,
                        obscureText: true,
                        isPassword: true,
                        validator: validateRequiredField,
                        enabled: !isLoading),
                    _buildTextField(
                        "Confirm Password", _confirmPasswordController,
                        obscureText: true,
                        isPassword: true,
                        validator: validateRequiredField,
                        enabled: !isLoading),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: isLoading
                                ? null
                                : () {
                                    setState(() => isVerifyingPassword = true);
                                    savePasswordChanges();
                                  },
                            child: const Text("Change Password"),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: isLoading
                                ? null
                                : () {
                                    setState(() {
                                      isChangingPassword = false;
                                      _passwordController.clear();
                                      _newPasswordController.clear();
                                      _confirmPasswordController.clear();
                                    });
                                  },
                            child: const Text("Cancel"),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
            if (isVerifyingPassword)
              _buildOtpSection("Enter OTP", () {
                final otp = _otpController.text;
                final newPhone = _phoneController.text;
                final dto = ChangePasswordOtpDto(
                  userGuid: user.guid,
                  phone: newPhone,
                  otp: otp,
                );
                context
                    .read<AuthBloc>()
                    .add(AuthEvent.verifyChangePasswordOtp(dto));
                setState(() {
                  isVerifyingPassword = false;
                  isChangingPassword = false;
                });
              }, isLoading: isLoading),
            const Divider(),
            const Text("Phone",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            if (!isChangingPhone)
              ListTile(
                title: Text(_phoneController.text),
                trailing: TextButton(
                  onPressed: isLoading
                      ? null
                      : () => setState(() => isChangingPhone = true),
                  child: const Text("Change"),
                ),
              ),
            if (isChangingPhone) ...[
              Form(
                key: _phoneFormKey,
                child: Column(
                  children: [
                    _buildTextField("New Phone", _phoneController,
                        validator: validateRequiredField, enabled: !isLoading),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: isLoading
                                ? null
                                : () {
                                    setState(() => isVerifyingPhone = true);
                                    savePhoneChanges();
                                  },
                            child: const Text("Save"),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: isLoading
                                ? null
                                : () {
                                    setState(() {
                                      isChangingPhone = false;
                                      _phoneController.text =
                                          _lastUser?.phone ?? '';
                                    });
                                  },
                            child: const Text("Cancel"),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
            if (isVerifyingPhone)
              _buildOtpSection("Enter OTP", () {
                final otp = _otpController.text;
                final newPhone = _phoneController.text;
                final dto = ChangePhoneOtpDto(
                  userGuid: user.guid,
                  phone: newPhone,
                  otp: otp,
                );
                context
                    .read<AuthBloc>()
                    .add(AuthEvent.verifyChangePhoneOtp(dto));
                setState(() {
                  isVerifyingPhone = false;
                  isChangingPhone = false;
                });
              }, isLoading: isLoading),
            const Divider(),
            const Text("Email",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            if (!isChangingEmail)
              ListTile(
                title: Text(_emailController.text.isEmpty
                    ? "No Email"
                    : _emailController.text),
                trailing: TextButton(
                  onPressed: isLoading
                      ? null
                      : () => setState(() => isChangingEmail = true),
                  child: Text(user.email.isEmpty ? "Set" : "Change"),
                ),
              ),
            if (isChangingEmail) ...[
              Form(
                key: _emailFormKey,
                child: Column(
                  children: [
                    _buildTextField("New Email", _emailController,
                        validator: validateEmail, enabled: !isLoading),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: (isLoading || isVerifyingEmail)
                                ? null
                                : () {
                                    setState(() => isVerifyingEmail = true);
                                    saveEmailChanges();
                                  },
                            child: const Text(
                              "Send Verification Code",
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: isLoading
                                ? null
                                : () {
                                    setState(() {
                                      isChangingEmail = false;
                                      _emailController.text =
                                          _lastUser?.email ?? '';
                                    });
                                  },
                            child: const Text("Cancel"),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
            if (isVerifyingEmail)
              _buildOtpSection("Enter Code from email", () {
                final email = _emailController.text;
                final otp = _otpController.text;
                final dto = ChangeEmailOtpDto(
                  userGuid: user.guid,
                  email: email,
                  otp: otp,
                );
                context
                    .read<AuthBloc>()
                    .add(AuthEvent.verifyChangeEmailOtp(dto));
                setState(() {
                  isVerifyingEmail = false;
                  isChangingEmail = false;
                  _otpController.clear();
                });
              }, isLoading: isLoading),
          ]),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool obscureText = false,
    bool isPassword = false,
    String? Function(String?)? validator,
    bool enabled = true,
  }) {
    return StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: TextFormField(
            validator: validator,
            controller: controller,
            obscureText: obscureText,
            enabled: enabled,
            decoration: InputDecoration(
              labelText: label,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(color: Colors.grey, width: 1),
              ),
              suffixIcon: isPassword
                  ? IconButton(
                      icon: Icon(obscureText
                          ? Icons.visibility_off
                          : Icons.visibility),
                      onPressed: enabled
                          ? () {
                              setState(() => obscureText = !obscureText);
                            }
                          : null,
                    )
                  : null,
            ),
          ),
        );
      },
    );
  }

  Widget _buildOtpSection(String label, VoidCallback onVerify,
      {bool isLoading = false}) {
    return Column(
      children: [
        _buildTextField(label, _otpController, enabled: !isLoading),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: isLoading ? null : onVerify,
          child: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2))
              : const Text("Verify OTP"),
        ),
      ],
    );
  }

  String? validateRequiredField(String? value) {
    if (value == null || value.isEmpty) return 'Field is required';
    if (value.contains(RegExp(r'\s'))) return 'Must not contain whitespace';
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return null;
    const emailRegex = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    if (!RegExp(emailRegex).hasMatch(value)) return 'Enter a valid email';
    return null;
  }
}
