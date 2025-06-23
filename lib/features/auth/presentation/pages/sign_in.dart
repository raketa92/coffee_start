import 'package:coffee_start/core/constants/routes.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/presentation/bloc/remote/auth/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final userNameController = TextEditingController();
  final genderController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();

  final phoneFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  bool isLoading = false;
  String errorMessage = '';
  String phone = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(phoneFocusNode);
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    userNameController.dispose();
    genderController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    phoneFocusNode.dispose();
    passwordFocusNode.dispose();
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

  void _signIn(AuthBloc authBloc) async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
        errorMessage = '';
      });

      final signInDto = SignInDto(
        password: passwordController.text,
        phone: phone,
      );
      authBloc.add(AuthEvent.signIn(signInDto));

      setState(() {
        isLoading = false;
      });
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign In'),
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          state.maybeWhen(
            loading: () {
              setState(() {
                isLoading = true;
                errorMessage = '';
              });
            },
            authenticated: (user) {
              setState(() {
                isLoading = false;
              });
              Navigator.pushNamedAndRemoveUntil(
                  context, homeRoute, (route) => false);
            },
            registered: (user) {
              Navigator.pushNamed(context, otpRoute, arguments: user.phone);
            },
            unverified: () {
              Navigator.pushNamed(context, otpRoute, arguments: phone);
            },
            orElse: () {},
            error: (error) {
              setState(() {
                isLoading = false;
                errorMessage = error;
              });
            },
          );
        },
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 50, horizontal: 30),
                  child: Column(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 250,
                        child: Image.asset('assets/images/coffee-cup.png'),
                      ),
                      const SizedBox(height: 16),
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
                              autovalidateMode: AutovalidateMode.always,
                              controller: phoneController,
                              focusNode: phoneFocusNode,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: passwordController,
                              focusNode: passwordFocusNode,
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
                                        _signIn(authBloc);
                                      },
                                      child: const Text('Sign In'),
                                    ),
                                  ),
                            const SizedBox(height: 16),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(
                                    context, forgotPasswordRoute);
                              },
                              child: const Text(
                                'Forgot Password?',
                                style: TextStyle(
                                  color: Colors.blue,
                                  decoration: TextDecoration.underline,
                                ),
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
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _title() {
    return const Column(
      children: [
        Text(
          'Welcome back',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        Text(
          'Login to your account',
          style: TextStyle(
            fontSize: 18,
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
        const Text('Don\'t have an account?'),
        const SizedBox(
          width: 4,
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, signUpRoute);
          },
          child: const Text(
            'Sign up',
            style: TextStyle(color: Colors.red),
          ),
        )
      ],
    );
  }
}
