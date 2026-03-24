import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../utils/colors.dart';
import '../../common_widgets/custom_app_bar.dart';
import '../../common_widgets/identity_form.dart';
import '../../../models/identity_model.dart';
import '../../../providers/identity_provider.dart';
import '../SCREEN1/identity_list_screen.dart';

class IdentityUpdateScreen extends StatefulWidget {
  final Identity identity;
  final int index;

  const IdentityUpdateScreen({
    super.key,
    required this.identity,
    required this.index,
  });

  @override
  State<IdentityUpdateScreen> createState() => _IdentityUpdateScreenState();
}

class _IdentityUpdateScreenState extends State<IdentityUpdateScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _genderController;
  late TextEditingController _birthDateController;
  late TextEditingController _occupationController;
  late TextEditingController _companyController;
  late TextEditingController _departmentController;
  late TextEditingController _jobTitleController;
  late TextEditingController _addressController;
  late TextEditingController _emailController;
  late TextEditingController _cellPhoneController;
  late bool _isFavorite;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final GlobalKey<IdentityFormState> _identityFormKey = GlobalKey<IdentityFormState>();

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _isFavorite = widget.identity.isFavorite;
    _firstNameController = TextEditingController(text: widget.identity.firstName);
    _lastNameController = TextEditingController(text: widget.identity.lastName);
    _genderController = TextEditingController(text: widget.identity.gender);
    _birthDateController = TextEditingController(text: widget.identity.birthDate);
    _occupationController = TextEditingController(text: widget.identity.occupation);
    _companyController = TextEditingController(text: widget.identity.company);
    _departmentController = TextEditingController(text: widget.identity.department);
    _jobTitleController = TextEditingController(text: widget.identity.jobTitle);
    _addressController = TextEditingController(text: widget.identity.address);
    _emailController = TextEditingController(text: widget.identity.email);
    _cellPhoneController = TextEditingController(text: widget.identity.cellPhone);
  }

  Future<void> _saveToPrefs(Identity updatedIdentity) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('identity_${widget.index}_firstname', updatedIdentity.firstName);
      await prefs.setString('identity_${widget.index}_lastname', updatedIdentity.lastName);
      await prefs.setString('identity_${widget.index}_gender', updatedIdentity.gender);
      await prefs.setString('identity_${widget.index}_birthdate', updatedIdentity.birthDate);
      await prefs.setString('identity_${widget.index}_occupation', updatedIdentity.occupation);
      await prefs.setString('identity_${widget.index}_company', updatedIdentity.company);
      await prefs.setString('identity_${widget.index}_department', updatedIdentity.department);
      await prefs.setString('identity_${widget.index}_jobtitle', updatedIdentity.jobTitle);
      await prefs.setString('identity_${widget.index}_address', updatedIdentity.address);
      await prefs.setString('identity_${widget.index}_email', updatedIdentity.email);
      await prefs.setString('identity_${widget.index}_cellphone', updatedIdentity.cellPhone);
      await prefs.setString('last_updated_identity', updatedIdentity.fullName);
    } catch (e) {
      print('Error saving to prefs: $e');
    }
  }

  void _handleUpdate(Identity updatedIdentity) {
    final identityWithFavorite = Identity(
      firstName: updatedIdentity.firstName,
      lastName: updatedIdentity.lastName,
      gender: updatedIdentity.gender,
      birthDate: updatedIdentity.birthDate,
      occupation: updatedIdentity.occupation,
      company: updatedIdentity.company,
      department: updatedIdentity.department,
      jobTitle: updatedIdentity.jobTitle,
      address: updatedIdentity.address,
      email: updatedIdentity.email,
      cellPhone: updatedIdentity.cellPhone,
      isFavorite: _isFavorite,
    );

    final provider = Provider.of<IdentityProvider>(context, listen: false);
    provider.updateIdentity(widget.index, identityWithFavorite);

    _saveToPrefs(identityWithFavorite);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Identity Updated Successfully!',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.pop(context, true);
  }

  void _onUpdateButtonPressed() {
    if (_identityFormKey.currentState?.validateAndSave() ?? false) {
    }
  }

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
                key: _identityFormKey,
                formKey: _formKey,
                showCopyIcons: true,
                firstNameController: _firstNameController,
                lastNameController: _lastNameController,
                genderController: _genderController,
                birthDateController: _birthDateController,
                occupationController: _occupationController,
                companyController: _companyController,
                departmentController: _departmentController,
                jobTitleController: _jobTitleController,
                addressController: _addressController,
                emailController: _emailController,
                cellPhoneController: _cellPhoneController,
                onSave: _handleUpdate,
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
                      child: InkWell(
                        onTap: _onUpdateButtonPressed,
                        borderRadius: BorderRadius.circular(25),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/update.png',
                                width: 20,
                                height: 20,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 22,
                                    height: 22,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.edit,
                                      color: Color(0xFF2A5298),
                                      size: 14,
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Update',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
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
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _genderController.dispose();
    _birthDateController.dispose();
    _occupationController.dispose();
    _companyController.dispose();
    _departmentController.dispose();
    _jobTitleController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    _cellPhoneController.dispose();
    super.dispose();
  }
}