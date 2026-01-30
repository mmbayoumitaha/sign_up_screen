import 'package:flutter/material.dart';
import 'package:sign_up_screen/presentation/auth/widgets/validation_row.dart';

import '../../../core/commonWidgest/app_text_field.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  bool _isEightCharacters = false;
  bool _containsNumber = false;
  bool _isPasswordMatch = false;

  bool _isPasswordObscure = true;
  bool _isConfirmObscure = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _confirmPassController.dispose();
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    _passController.addListener(_validatePassword);

    _confirmPassController.addListener(_validatePassword);
  }

  void _validatePassword() {
    final pass = _passController.text;
    final confirmPass = _confirmPassController.text;

    setState(() {
      _isEightCharacters = pass.length >= 8;

      _containsNumber = pass.contains(RegExp(r'[0-9]'));

      _isPasswordMatch = pass.isNotEmpty && pass == confirmPass;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          SizedBox(height: 30),
          AppTextField(
            hint: 'alex@example.com',
            label: 'Email Address',
            controller: _emailController,
          ),
          SizedBox(height: 20),
          AppTextField(
            hint: '01012649751',
            label: 'Phone Number',
            controller: _phoneController,
          ),
          SizedBox(height: 20),
          AppTextField(
            label: 'Passowrd',
            hint: 'Passowrd',
            isPassword: true,
            suffixIcon: Icons.visibility,
            controller: _passController,
            isObscure: _isPasswordObscure,
            showEyeIcon: true,
            onToggleVisibility: () {
              setState(() {
                _isPasswordObscure = !_isPasswordObscure;
              });
            },
          ),
          SizedBox(height: 20),
          AppTextField(
            label: 'Confirm Passowrd',
            hint: 'Confirm Passowrd',
            isPassword: true,
            suffixIcon: Icons.visibility,
            controller: _confirmPassController,
            isObscure: _isConfirmObscure,
            showEyeIcon: true,
            onToggleVisibility: () {
              setState(() {
                _isConfirmObscure = !_isConfirmObscure;
              });
            },
          ),
          SizedBox(height: 20),

          ValidationRow(
            text: "At least 8 characters",
            isValid: _isEightCharacters,
          ),
          ValidationRow(text: "Contains a number", isValid: _containsNumber),
          ValidationRow(text: "Passwords match", isValid: _isPasswordMatch),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
