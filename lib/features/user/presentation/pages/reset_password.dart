import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _otpFormKey = GlobalKey<FormState>();

  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  bool isVerifyingPassword = false;

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _resetPassword() {
    if (_formKey.currentState!.validate()) {
      setState(() => isVerifyingPassword = true);
      // Send OTP to user's phone
    }
  }

  void _verifyOtp() {
    if (_otpFormKey.currentState!.validate()) {
      setState(() => isVerifyingPassword = false);
      // Proceed with OTP verification
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildResetPasswordPage();
  }

  String? _commonValidation(String? value, String label) {
    if (value == null || value.isEmpty) {
      return 'Please enter $label';
    }
    return null;
  }

  String? Function(String?) validate({
    required String label,
    bool isPassword = false,
    bool isPhone = false,
  }) {
    return (value) {
      final commonValidationResult = _commonValidation(value, label);
      if (commonValidationResult != null) {
        return commonValidationResult;
      }

      if (isPassword) {
        if (value!.length < 6) {
          return 'Password must be at least 6 characters long';
        }
        if (_newPasswordController.text != _confirmPasswordController.text) {
          return 'Passwords do not match';
        }
      }

      if (isPhone) {
        if (value!.length != 12) {
          return 'Phone number must be 12 digits';
        }
        if (!value.startsWith('+993')) {
          return 'Phone number must start with +993';
        }
      }

      return null;
    };
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String? Function(String?) validator,
    bool obscureText = false,
    bool isPassword = false,
    int? maxLength,
  }) {
    return StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: TextFormField(
            controller: controller,
            obscureText: obscureText,
            maxLength: maxLength,
            maxLengthEnforcement:
                maxLength != null ? MaxLengthEnforcement.enforced : null,
            validator: validator,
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

  Widget _buildOtpSection(String label) {
    return Form(
      key: _otpFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextField(
              label: label,
              controller: _otpController,
              validator: validate(label: "OTP")),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _verifyOtp,
            child: const Text("Verify OTP"),
          ),
        ],
      ),
    );
  }

  Widget _buildResetPasswordPage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reset Password"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Column(
                children: [
                  Center(
                    child: Icon(
                      Icons.lock,
                      size: 100,
                      color: Colors.blueGrey,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text("Reset Password",
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 20),
              Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildTextField(
                          label: "New Password",
                          controller: _newPasswordController,
                          obscureText: true,
                          isPassword: true,
                          validator: validate(
                              label: "New Password", isPassword: true)),
                      _buildTextField(
                          label: "Confirm Password",
                          controller: _confirmPasswordController,
                          obscureText: true,
                          isPassword: true,
                          validator: validate(
                              label: "Confirm Password", isPassword: true)),
                      _buildTextField(
                          label: "Phone",
                          controller: _phoneController,
                          maxLength: 12,
                          validator: validate(label: "Phone", isPhone: true)),
                    ],
                  )),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _resetPassword,
                // onPressed: () {
                //   setState(() => isVerifyingPassword = true);
                //   // Send OTP to user's phone
                // },
                child: const Text("Reset Password"),
              ),
              if (isVerifyingPassword) _buildOtpSection("Enter OTP"),
              const Divider(),
            ],
          ),
        ),
      ),
    );
  }
}
