import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:password_manager/screens/passwordgeneratorscreen.dart';
import 'package:password_manager/widgets/password_field_unrestricted.dart';
import '../constants/AppColors.dart';
import '../controllers/login_controller.dart';
import '../widgets/password_field.dart';
import '../widgets/pro_button.dart';
import '../widgets/field_label.dart';
import '../widgets/inputfield.dart';
import '../widgets/login_item.dart';

class EditLoginScreen extends StatefulWidget {
  final LoginItem item;

  const EditLoginScreen({super.key, required this.item});

  @override
  State<EditLoginScreen> createState() => _EditLoginScreenState();
}

class _EditLoginScreenState extends State<EditLoginScreen> {
  late TextEditingController _usernameController;
  late TextEditingController _passwordController;
  late TextEditingController _urlController;
  bool _obscurePassword = true;
  bool _isUpdating = false;

  final LoginController _loginController = Get.find<LoginController>();

  @override
  void initState() {
    super.initState();
    // Pre-fill with existing data
    _usernameController =
        TextEditingController(text: widget.item.username);
    _passwordController =
        TextEditingController(text: widget.item.password);
    _urlController = TextEditingController(text: widget.item.url);
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _update() async {
    if (_usernameController.text.trim().isEmpty ||
        _passwordController.text.trim().isEmpty) {
      Get.snackbar(
        'Missing Fields',
        'Please enter username and password',
        backgroundColor: AppColors.cardBackground,
        colorText: AppColors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    setState(() => _isUpdating = true);

    // ✅ Same ID — updates the existing entry in SharedPreferences
    final updatedItem = widget.item.copyWith(
      username: _usernameController.text.trim(),
      password: _passwordController.text.trim(),
      url: _urlController.text.trim(),
    );

    await _loginController.updateItem(updatedItem);

    setState(() => _isUpdating = false);

    Get.back(); // go back to home
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.white,
                      size: 20,
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const ProButton(),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // App Icon + Name
            Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      widget.item.appIconPath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Center(
                        child: Text(
                          widget.item.appName[0],
                          style: const TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.item.appName,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      Icons.edit,
                      color: AppColors.white.withOpacity(0.4),
                      size: 14,
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Form Fields
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Username
                    FieldLabel(label: 'Username'),
                    const SizedBox(height: 8),
                    InputField(
                      controller: _usernameController,
                      hint: 'Type a username',
                    ),

                    const SizedBox(height: 18),

                    // Password
                    FieldLabel(label: 'Password'),
                    const SizedBox(height: 8),
                    PasswordFieldunrestricted(
                      controller: _passwordController,
                      obscure: _obscurePassword,
                      onToggle: () => setState(
                              () => _obscurePassword = !_obscurePassword),
                    ),

                    const SizedBox(height: 6),

                    GestureDetector(
                      onTap: () async {
                        final generatedPassword = await showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (_) => PasswordGeneratorScreen(),
                        );

                        if (generatedPassword != null && generatedPassword is String) {
                          setState(() {
                            _passwordController.text = generatedPassword;
                          });

                          Get.snackbar(
                            'Success',
                            'Password generated successfully',
                            backgroundColor: AppColors.cardBackground,
                            colorText: AppColors.white,
                            snackPosition: SnackPosition.BOTTOM,
                            margin: const EdgeInsets.all(16),
                            borderRadius: 12,
                          );
                        }
                      },
                      child: const Text(
                        'Generate Password',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // URL
                    FieldLabel(label: 'URL'),
                    const SizedBox(height: 8),
                    InputField(
                      controller: _urlController,
                      hint: 'Enter this website URL',
                    ),

                    const SizedBox(height: 36),

                    // Update Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _isUpdating ? null : _update,
                        icon: _isUpdating
                            ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                            : const Icon(
                          Icons.sync,
                          color: Colors.white,
                          size: 18,
                        ),
                        label: Text(
                          _isUpdating ? 'Updating...' : 'Update',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

