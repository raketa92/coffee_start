import 'package:coffee_start/core/constants/routes.dart';
import 'package:coffee_start/core/constants/storage_keys.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/presentation/bloc/remote/auth/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum MenuType { guest, authenticated, unverified, registered }

class AccountMenuPage extends StatelessWidget {
  const AccountMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, true);
          },
        ),
      ),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return _buildBody(context, state);
        },
      ),
    );
  }

  _buildBody(BuildContext context, AuthState state) {
    List<Widget> menuItems = [];
    state.maybeWhen(registered: (user) {
      menuItems = _getMenuItems(context, MenuType.registered, user.phone);
    }, authenticated: (user) {
      menuItems = _getMenuItems(context, MenuType.authenticated);
    }, orElse: () {
      menuItems = _getMenuItems(context, MenuType.guest);
    });

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      child: Column(
        children: menuItems,
      ),
    );
  }

  _menuItem(
      String title, String description, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.blue.withAlpha(50),
      highlightColor: Colors.grey.withAlpha(50),
      borderRadius: BorderRadius.circular(40),
      child: Material(
        color: Colors.transparent,
        child: SizedBox(
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    border: Border.all(width: 1, color: Colors.blueGrey)),
                child: Icon(
                  icon,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  Text(description,
                      style:
                          const TextStyle(color: Colors.blueGrey, fontSize: 15))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Are you sure you want to log out?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                final authBloc = context.read<AuthBloc>();
                authBloc.add(const AuthEvent.logout());
                Navigator.pop(context);
              },
              child: const Text(
                "Logout",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  List<Widget> _getMenuItems(BuildContext context, MenuType type,
      [String? userPhone]) {
    if (type == MenuType.guest) {
      return [
        _menuItem('Sign in', 'login to your account', Icons.login_outlined, () {
          Navigator.pushNamed(context, signInRoute);
        }),
        menuDivider(),
        _menuItem('Sign up', 'Create account', Icons.person_add_alt_1_outlined,
            () {
          Navigator.pushNamed(context, signUpRoute);
        }),
        menuDivider(),
        _menuItem('Clear data', 'Clear storage', Icons.clear_rounded, () async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setBool(firstTimeKey, true);
          await prefs.setBool(isGuestKey, false);
        }),
      ];
    } else if (type == MenuType.authenticated) {
      return [
        _menuItem(
            'Details', 'Set account details', Icons.person_outline_rounded, () {
          Navigator.pushNamed(context, profileRoute);
        }),
        menuDivider(),
        _menuItem('Security', 'Manage account security', Icons.shield_outlined,
            () {
          Navigator.pushNamed(context, securityRoute);
        }),
        menuDivider(),
        _menuItem('Logout', 'Logout from account', Icons.logout, () {
          _showLogoutConfirmationDialog(context);
        }),
        menuDivider(),
        _menuItem('Delete account', 'Delete your account', Icons.delete_outline,
            () {}),
      ];
    } else if (type == MenuType.registered) {
      return [
        _menuItem('Verify phone', 'verify phone number via otp',
            Icons.pending_actions_outlined, () {
          context.read()<AuthBloc>().add(
                AuthEvent.requestOtp(RequestOtpDto(phone: userPhone!)),
              );
          Navigator.pushNamed(context, otpRoute, arguments: userPhone);
        }),
        menuDivider(),
        _menuItem('Sign in', 'login to your account', Icons.login_outlined, () {
          Navigator.pushNamed(context, signInRoute);
        }),
        menuDivider(),
        _menuItem('Sign up', 'Create account', Icons.person_add_alt_1_outlined,
            () {
          Navigator.pushNamed(context, signUpRoute);
        }),
        menuDivider(),
        _menuItem('Clear data', 'Clear storage', Icons.clear_rounded, () async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setBool(firstTimeKey, true);
          await prefs.setBool(isGuestKey, false);
        }),
      ];
    } else {
      return [const Text('Invalid auth state')];
    }
  }
}

Divider menuDivider() {
  return const Divider(
    thickness: 1,
    height: 30,
  );
}
