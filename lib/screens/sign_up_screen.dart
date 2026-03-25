import 'package:flutter/material.dart';
import '../constants/AppColors.dart';
import '../utils/hash_util.dart';
import '../widgets/password_field.dart';
import '../widgets/primary_button.dart';
import '../services/shared_prefs_service.dart';
import 'auto_fill_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController masterController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  Future<void> createMasterPassword() async {
    if (masterController.text.isEmpty || confirmController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    if (masterController.text != confirmController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    String hashed = HashUtil.hashPassword(masterController.text);
    await SharedPrefsService.saveMasterPassword(hashed);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AutofillInstructionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // resizeToAvoidBottomInset pushes content up when keyboard opens
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top -
                  MediaQuery.of(context).padding.bottom,
            ),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  const SizedBox(height: 30),

                  SizedBox(
                    height: 200,
                    width: 200,
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          "assets/images/circles.png",
                          height: 200,
                          width: 200,
                        ),
                        Image.asset(
                          "assets/images/lock.png",
                          width: 60,
                          height: 60,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 0),

                  const Text(
                    "Set Your Master Password",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.2,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Create an 8-character password to securely\nmanage your account",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.45),
                      fontSize: 14,
                      height: 1.5,
                      letterSpacing: 0.2,
                    ),
                  ),

                  const SizedBox(height: 36),

                  PasswordField(
                    label: "Master Password",
                    hint: "Enter your password",
                    controller: masterController,
                  ),

                  const SizedBox(height: 15),

                  PasswordField(
                    label: "Confirm Password",
                    hint: "Confirm master password",
                    controller: confirmController,
                  ),

                  const Spacer(),

                  const SizedBox(height: 30),

                  PrimaryButton(text: "Continue", onTap: createMasterPassword),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}