import 'package:coffee_start/core/constants/routes.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/presentation/bloc/remote/auth/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();

  final phoneFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();

  String phone = '';
  bool isLoading = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(phoneFocusNode);
    });
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
    phoneFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration(String label, FocusNode focusNode) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: Colors.grey, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: Colors.blue, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: Colors.grey, width: 1),
      ),
    );
  }

  void _signUp(AuthBloc authBloc) async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
        errorMessage = '';
      });

      final signUpDto = SignUpDto(
        password: passwordController.text,
        phone: phone,
      );
      authBloc.add(AuthEvent.signUp(signUpDto));

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          state.maybeWhen(loading: () {
            setState(() {
              isLoading = true;
              errorMessage = '';
            });
          }, registered: (user) {
            setState(() {
              isLoading = false;
            });
            Navigator.pushNamed(context, otpRoute, arguments: user.phone);
          }, orElse: () {
            setState(() {
              isLoading = false;
            });
            Navigator.pushNamed(context, otpRoute, arguments: 'user.phone');
          }, error: (error) {
            setState(() {
              isLoading = false;
              errorMessage = error;
              setState(() {
                isLoading = false;
              });
              Navigator.pushNamed(context, otpRoute, arguments: 'user.phone');
            });
          });
        },
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(top: 70, left: 30, right: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _title(),
                      const SizedBox(height: 240),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            IntlPhoneField(
                              key: const Key('phone'),
                              decoration:
                                  _inputDecoration("Phone", passwordFocusNode),
                              countries: const [
                                Country(
                                    code: 'TK',
                                    dialCode: '993',
                                    name: 'Turkmenistan',
                                    flag: '🇹🇲',
                                    nameTranslations: {
                                      "en": "Turkmenistan",
                                      "ru": "Туркменистан",
                                    },
                                    minLength: 8,
                                    maxLength: 8)
                              ],
                              initialCountryCode: 'TK',
                              onChanged: (phone) {
                                setState(() {
                                  this.phone = phone.completeNumber;
                                });
                              },
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
                              validator: (value) {
                                if (value == null || value.number.isEmpty) {
                                  return 'Phone is required';
                                }
                                return null;
                              },
                              autovalidateMode: AutovalidateMode.always,
                              controller: phoneController,
                              focusNode: phoneFocusNode,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: passwordController,
                              decoration: _inputDecoration(
                                  "Password", passwordFocusNode),
                              obscureText: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Password is required';
                                }
                                return null;
                              },
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: confirmPasswordController,
                              decoration: _inputDecoration(
                                  "Confirm Password", confirmPasswordFocusNode),
                              obscureText: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Confirm Password is required';
                                } else if (value != passwordController.text) {
                                  return 'Password does not match';
                                }
                                return null;
                              },
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                            ),
                            const SizedBox(height: 25),
                            if (errorMessage.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  errorMessage,
                                  style: const TextStyle(color: Colors.red),
                                ),
                              ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const Text(
                                  'By signing up, you agree to',
                                  textAlign: TextAlign.right,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(
                                        context, forgotPasswordRoute);
                                  },
                                  child: const Text(
                                    'Terms & Privacy.',
                                    textAlign: TextAlign.right,
                                    style: TextStyle(
                                      color: Color.fromARGB(177, 34, 206, 62),
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            isLoading
                                ? const CircularProgressIndicator()
                                : SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          elevation: 3,
                                          shadowColor: const Color(0xFF66C475)
                                              .withValues(alpha: 0.4),
                                          backgroundColor:
                                              const Color(0xFF66C475),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          )),
                                      onPressed: () {
                                        final authBloc =
                                            context.read<AuthBloc>();
                                        _signUp(authBloc);
                                      },
                                      child: const Text('SIGN UP'),
                                    ),
                                  ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            _footer(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  _title() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Create Account',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          'Join Coffee Club for personalized brews.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _footer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Already have an account?'),
        const SizedBox(
          width: 4,
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, signInRoute);
          },
          child:
              const Text('Sign in', style: TextStyle(color: Color(0xFF66C475))),
        )
      ],
    );
  }
}
