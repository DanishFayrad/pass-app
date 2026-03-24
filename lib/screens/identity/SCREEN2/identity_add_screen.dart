import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../utils/colors.dart';
import '../SCREEN1/identity_list_screen.dart';
import '../../common_widgets/custom_app_bar.dart';
import '../../common_widgets/identity_form.dart';
import '../../../providers/identity_provider.dart';

class IdentityAddScreen extends StatelessWidget {
  IdentityAddScreen({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final GlobalKey<IdentityFormState> _identityFormKey = GlobalKey<IdentityFormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(
              onBackPressed: () => Navigator.pop(context),
              rightButtonText: 'Pro',
            ),
            Container(
              width: double.infinity,
              height: 1,
              color: AppColors.borderBlue,
            ),
            Expanded(
              child: IdentityForm(
                formKey: _formKey,
                key: _identityFormKey,
                onSave: (identity) {
                  Provider.of<IdentityProvider>(context, listen: false).addIdentity(identity);
                },
                bottomWidget: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.buttonBlue,
                      borderRadius: BorderRadius.circular(120),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: Builder(
                        builder: (buttonContext) => InkWell(
                          onTap: () {
                            if (_identityFormKey.currentState?.validateAndSave() ?? false) {
                              Navigator.pushReplacement(
                                buttonContext,
                                MaterialPageRoute(
                                  builder: (context) => const IdentityListScreen(),
                                ),
                              );
                            }
                          },
                          borderRadius: BorderRadius.circular(120),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 24,
                                  child: Center(
                                    child: Image.asset(
                                      'assets/images/save.png',
                                      width: 17,
                                      height: 17,
                                      fit: BoxFit.contain,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Icon(
                                          Icons.save,
                                          color: AppColors.buttonBlue,
                                          size: 18,
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Padding(
                                  padding: EdgeInsets.only(top: 2),
                                  child: Text(
                                    'Save',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 0),
          ],
        ),
      ),
    );
  }
}