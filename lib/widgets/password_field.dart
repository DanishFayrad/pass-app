import 'package:flutter/material.dart';
import '../constants/AppColors.dart';

class PasswordField extends StatefulWidget {
  final String hint;
  final String label;
  final TextEditingController controller;

  const PasswordField({
    super.key,
    required this.hint,
    required this.label,
    required this.controller,
  });

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool obscure = true;
  String? _errorText;

  void _validate(String value) {
    setState(() {
      if (value.isEmpty) {
        _errorText = null;
      } else if (value.length < 8) {
        _errorText = "Password must be at least 8 characters";
      } else if (!RegExp(r'[0-9]').hasMatch(value)) {
        _errorText = "Password must contain at least one number";
      } else if (!RegExp(r'[A-Z]').hasMatch(value)) {
        _errorText = "Password must contain at least one uppercase letter";
      } else if (!RegExp(r'[a-z]').hasMatch(value)) {
        _errorText = "Password must contain at least one lowercase letter";
      } else if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(value)) {
        _errorText = "Password must contain at least one special character";
      } else {
        _errorText = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: obscure,
      onChanged: _validate,
      style: TextStyle(color: AppColors.white),
      decoration: InputDecoration(
        labelText: widget.label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelStyle: TextStyle(
          color: Colors.white.withOpacity(0.6),
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        hintText: widget.hint,
        hintStyle: const TextStyle(color: Colors.white38),
        errorText: _errorText,
        errorStyle: const TextStyle(
          color: Color(0xFFFF6B6B),
          fontSize: 11,
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.12)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: _errorText != null
                ? const Color(0xFFFF6B6B)
                : Colors.white.withOpacity(0.12),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: _errorText != null
                ? const Color(0xFFFF6B6B)
                : Colors.white.withOpacity(0.25),
          ),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off : Icons.visibility,
            color: Colors.white38,
          ),
          onPressed: () {
            setState(() {
              obscure = !obscure;
            });
          },
        ),
      ),
    );
  }
}