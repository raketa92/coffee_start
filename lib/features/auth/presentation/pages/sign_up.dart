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
        phone: phoneController.text,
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
      appBar: AppBar(
        title: const Text('Sign Up'),
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          state.when(
              initial: () {},
              loading: () {
                setState(() {
                  isLoading = true;
                  errorMessage = '';
                });
              },
              authenticated: (guid, email, userName, firstName, lastName, phone,
                  gender, role, isVerified, isActive) {
                setState(() {
                  isLoading = false;
                });
                Navigator.pushNamedAndRemoveUntil(
                    context, homeRoute, (route) => false);
              },
              unauthenticated: () {},
              tokenRenewed: () {},
              error: (error) {
                setState(() {
                  isLoading = false;
                  errorMessage = error;
                });
              });
        },
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 250,
                        child: Image.asset('assets/images/coffee-cup.png'),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      _title(),
                      const SizedBox(height: 16),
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
                              // autofocus: true,
                              autovalidateMode: AutovalidateMode.always,
                              controller: phoneController,
                              focusNode: phoneFocusNode,
                            ),
                            // TextFormField(
                            //   controller: phoneController,
                            //   keyboardType: TextInputType.phone,
                            //   inputFormatters: [
                            //     FilteringTextInputFormatter.digitsOnly
                            //   ],
                            //   decoration:
                            //       _inputDecoration("Phone", phoneFocusNode),
                            //   validator: (value) {
                            //     if (value == null || value.isEmpty) {
                            //       return 'Phone is required';
                            //     }
                            //     return null;
                            //   },
                            // ),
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
                              autovalidateMode: AutovalidateMode.always,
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
                              autovalidateMode: AutovalidateMode.always,
                            ),
                            const SizedBox(height: 40),
                            if (errorMessage.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  errorMessage,
                                  style: const TextStyle(color: Colors.red),
                                ),
                              ),
                            const SizedBox(height: 40),
                            isLoading
                                ? const CircularProgressIndicator()
                                : SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        final authBloc =
                                            context.read<AuthBloc>();
                                        _signUp(authBloc);
                                      },
                                      child: const Text('Sign Up'),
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
      children: [
        Text(
          'Create new account',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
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
          child: const Text(
            'Sign in',
            style: TextStyle(color: Colors.red),
          ),
        )
      ],
    );
  }
}
