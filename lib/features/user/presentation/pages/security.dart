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

  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    authState.maybeWhen(
        authenticated: (user) {
          _emailController.text = user.email;
          _phoneController.text = user.phone;
        },
        orElse: () {});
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
            final UpdatePasswordDto dto = UpdatePasswordDto(
              userGuid: user.guid,
              password: _newPasswordController.text,
              oldPassword: _passwordController.text,
            );
            context.read<UserBloc>().add(UserEvent.updatePassword(dto));
          },
          orElse: () {});
    }
  }

  void savePhoneChanges() {
    if (_phoneFormKey.currentState!.validate()) {
      final authState = context.read<AuthBloc>().state;
      authState.maybeWhen(
          authenticated: (user) {
            final UpdatePhoneDto dto = UpdatePhoneDto(
              userGuid: user.guid,
              phone: _phoneController.text,
            );
            context.read<UserBloc>().add(UserEvent.updatePhone(dto));

            final updatedUser = user.copyWith(phone: _phoneController.text);
            context.read<AuthBloc>().add(AuthEvent.setUser(updatedUser));
          },
          orElse: () {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(builder: (context, state) {
      return state.maybeWhen(
        authenticated: (user) {
          return _buildSecurityPage(user);
        },
        orElse: () {
          return const Center(child: CircularProgressIndicator());
        },
      );
    });
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool obscureText = false,
      bool isPassword = false,
      String? Function(String?)? validator}) {
    return StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: TextFormField(
            validator: validator,
            controller: controller,
            obscureText: obscureText,
            decoration: InputDecoration(
              labelText: label,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(color: Colors.grey, width: 1),
              ),
              suffixIcon: isPassword
                  ? IconButton(
                      icon: Icon(
                        obscureText ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          obscureText = !obscureText;
                        });
                      },
                    )
                  : null,
            ),
          ),
        );
      },
    );
  }

  Widget _buildOtpSection(String label, VoidCallback onVerify) {
    return Column(
      children: [
        _buildTextField(label, _otpController),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: onVerify,
          child: const Text("Verify OTP"),
        ),
      ],
    );
  }

  Widget _buildSecurityPage(UserEntity user) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Security"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Password",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              if (!isChangingPassword)
                ListTile(
                  title: const Text(
                    "********",
                  ),
                  trailing: TextButton(
                    onPressed: () => setState(() => isChangingPassword = true),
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
                            validator: validateRequiredField),
                        _buildTextField("New Password", _newPasswordController,
                            obscureText: true,
                            isPassword: true,
                            validator: validateRequiredField),
                        _buildTextField(
                            "Confirm Password", _confirmPasswordController,
                            obscureText: true,
                            isPassword: true,
                            validator: validateRequiredField),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            setState(() => isVerifyingPassword = true);
                            savePasswordChanges();
                          },
                          child: const Text("Change Password"),
                        ),
                      ],
                    ))
              ],
              if (isVerifyingPassword)
                _buildOtpSection("Enter OTP", () {
                  String otp = _otpController.text;
                  String newPhone = _phoneController.text;
                  print('Entered OTP: $otp');

                  final changePhonePasswordOtp = ChangePasswordOtpDto(
                    userGuid: user.guid,
                    phone: newPhone,
                    otp: otp,
                  );
                  context.read<AuthBloc>().add(
                      AuthEvent.verifyChangePassswordOtp(
                          changePhonePasswordOtp));
                  setState(() {
                    isVerifyingPassword = false;
                    isChangingPassword = false;
                  });
                }),
              const Divider(),
              const Text("Phone",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              if (!isChangingPhone)
                ListTile(
                  title: Text(_phoneController.text),
                  trailing: TextButton(
                    onPressed: () => setState(() => isChangingPhone = true),
                    child: const Text("Change"),
                  ),
                ),
              if (isChangingPhone) ...[
                Form(
                    key: _phoneFormKey,
                    child: Column(
                      children: [
                        _buildTextField("New Phone", _phoneController,
                            validator: validateRequiredField),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            setState(() => isVerifyingPhone = true);
                            savePhoneChanges();
                          },
                          child: const Text("Save"),
                        ),
                      ],
                    ))
              ],
              if (isVerifyingPhone)
                _buildOtpSection("Enter OTP", () {
                  String otp = _otpController.text;
                  String newPhone = _phoneController.text;
                  print('Entered OTP: $otp');

                  final changePhoneOtp = ChangePhoneOtpDto(
                    userGuid: user.guid,
                    phone: newPhone,
                    otp: otp,
                  );
                  context
                      .read<AuthBloc>()
                      .add(AuthEvent.verifyChangePhoneOtp(changePhoneOtp));
                  setState(() {
                    isVerifyingPhone = false;
                    isChangingPhone = false;
                  });
                }),
              const Divider(),
              const Text("Email",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              if (!isChangingEmail)
                ListTile(
                  title: Text(_emailController.text.isEmpty
                      ? "No Email"
                      : _emailController.text),
                  trailing: TextButton(
                    onPressed: () => setState(() => isChangingEmail = true),
                    child: const Text("Change"),
                  ),
                ),
              if (isChangingEmail) ...[
                Form(
                    key: _emailFormKey,
                    child: Column(
                      children: [
                        _buildTextField("New Email", _emailController,
                            validator: validateEmail),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            setState(() => isVerifyingEmail = true);
                            // Send verification link to new email
                          },
                          child: const Text("Send Verification Link"),
                        ),
                      ],
                    ))
              ],
              if (isVerifyingEmail)
                _buildOtpSection("Enter Code from Email", () {
                  setState(() {
                    isVerifyingEmail = false;
                    isChangingEmail = false;
                  });
                }),
            ],
          ),
        ),
      ),
    );
  }

  String? validateRequiredField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Field is required';
    }
    if (value.contains(RegExp(r'\s'))) {
      return 'Must not contain whitespace';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    const emailRegex = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';

    if (!RegExp(emailRegex).hasMatch(value)) {
      return 'Enter a valid email';
    }

    return null;
  }
}
