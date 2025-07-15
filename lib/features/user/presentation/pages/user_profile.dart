import 'package:coffee_start/features/auth/presentation/bloc/remote/auth/auth_bloc.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/domain/entities/user.dart';
import 'package:coffee_start/features/user/presentation/bloc/remote/user/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  bool _isEditing = false;
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _userNameController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _genderController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    final authState = context.read<AuthBloc>().state;
    authState.maybeWhen(
      authenticated: (user) {
        _populateControllers(user);
      },
      orElse: () {},
    );
  }

  void toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
    });
  }

  void saveChanges() {
    if (_formKey.currentState!.validate()) {
      final authState = context.read<AuthBloc>().state;
      authState.maybeWhen(
          authenticated: (user) {
            final UpdateProfileDto dto = UpdateProfileDto(
              userGuid: user.guid,
              userName: _userNameController.text,
              firstName: _firstNameController.text,
              lastName: _lastNameController.text,
              gender: _genderController.text,
            );
            context.read<UserBloc>().add(UserEvent.updateProfile(dto));

            final updatedUser = user.copyWith(
              userName: _userNameController.text,
              firstName: _firstNameController.text,
              lastName: _lastNameController.text,
              gender: _genderController.text,
            );
            context.read<AuthBloc>().add(
                  AuthEvent.setUser(updatedUser),
                );
          },
          orElse: () {});
    }
  }

  void _populateControllers(UserEntity user) {
    _userNameController.text = user.userName;
    _firstNameController.text = user.firstName;
    _lastNameController.text = user.lastName;
    _genderController.text = user.gender;
    _emailController.text = user.email;
    _phoneController.text = user.phone;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UserBloc, UserState>(
      listener: (context, userState) {
        userState.maybeWhen(
          profileUpdated: (_) {
            setState(() {
              _isEditing = false;
            });
          },
          error: (_) {},
          orElse: () {},
        );
      },
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          state.maybeWhen(
            authenticated: (user) {
              _populateControllers(user);
            },
            orElse: () {},
          );
        },
        child: BlocBuilder<AuthBloc, AuthState>(builder: (context, state) {
          return state.maybeWhen(
            authenticated: (user) {
              return _buildProfilePage(user);
            },
            orElse: () {
              return const Center(child: CircularProgressIndicator());
            },
          );
        }),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool enabled = true, String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        enabled: enabled,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          filled: !enabled,
          fillColor: !enabled ? Colors.grey[50] : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(color: Colors.grey, width: 1),
          ),
        ),
      ),
    );
  }

  Widget _buildProfilePage(UserEntity user) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Profile"),
        actions: [
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: toggleEdit,
            )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField("Username", _userNameController,
                  enabled: _isEditing, validator: validateUsername),
              _buildTextField("First Name", _firstNameController,
                  enabled: _isEditing),
              _buildTextField("Last Name", _lastNameController,
                  enabled: _isEditing),
              _buildTextField("Email", _emailController, enabled: false),
              _buildTextField("Phone", _phoneController, enabled: false),
              _buildTextField("Gender", _genderController, enabled: _isEditing),
              if (_isEditing) ...[
                const SizedBox(height: 20),
                _buildSaveButton()
              ]
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return BlocBuilder<UserBloc, UserState>(
      builder: (context, userState) {
        final isLoading = userState.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        return ElevatedButton(
          onPressed: isLoading ? null : saveChanges,
          child: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text("Save"),
        );
      },
    );
  }

  String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    if (value.contains(RegExp(r'\s'))) {
      return 'Username must not contain whitespace';
    }
    return null;
  }
}
