import 'package:flutter/material.dart';
import 'package:sign_up_screen/core/resources/app_colors.dart';

import '../resources/app_text_styles.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    this.suffixIcon,
    this.isPassword = false,
    required this.controller,
    this.isObscure = false,
    this.onToggleVisibility,
    this.showEyeIcon = false,
  });

  final String label;
  final String hint;
  final IconData? suffixIcon;
  final bool isPassword;
  final TextEditingController controller;
  final bool isObscure;
  final VoidCallback? onToggleVisibility;
  final bool showEyeIcon;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: AppTextStyles.blackColor16SemiBold),
        SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          obscureText: widget.isObscure,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintStyle: AppTextStyles.pinkColor14Normal,
            hintText: widget.hint,
            suffixIcon: widget.showEyeIcon
                ? IconButton(
                    icon: Icon(
                      widget.isObscure
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: Color(0xFF7F27FF),
                    ),
                    onPressed: widget.onToggleVisibility,
                  )
                : null,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        // SizedBox(height: 20),
      ],
    );
  }
}
