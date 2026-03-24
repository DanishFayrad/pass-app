import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import '../../../utils/colors.dart';
import '../../../models/identity_model.dart';
import '../../../providers/identity_provider.dart';

class IdentityForm extends StatefulWidget {
  final Widget? bottomWidget;
  final GlobalKey<FormState> formKey;
  final TextEditingController? firstNameController;
  final TextEditingController? lastNameController;
  final TextEditingController? genderController;
  final TextEditingController? birthDateController;
  final TextEditingController? occupationController;
  final TextEditingController? companyController;
  final TextEditingController? departmentController;
  final TextEditingController? jobTitleController;
  final TextEditingController? addressController;
  final TextEditingController? emailController;
  final TextEditingController? cellPhoneController;
  final bool showCopyIcons;
  final Function(Identity)? onSave;

  const IdentityForm({
    super.key,
    this.bottomWidget,
    required this.formKey,
    this.firstNameController,
    this.lastNameController,
    this.genderController,
    this.birthDateController,
    this.occupationController,
    this.companyController,
    this.departmentController,
    this.jobTitleController,
    this.addressController,
    this.emailController,
    this.cellPhoneController,
    this.onSave,
    this.showCopyIcons = false,
  });

  @override
  State<IdentityForm> createState() => IdentityFormState();
}

class IdentityFormState extends State<IdentityForm> {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _genderController;
  late final TextEditingController _birthDateController;
  late final TextEditingController _occupationController;
  late final TextEditingController _companyController;
  late final TextEditingController _departmentController;
  late final TextEditingController _jobTitleController;
  late final TextEditingController _addressController;
  late final TextEditingController _emailController;
  late final TextEditingController _cellPhoneController;

  final FocusNode _firstNameFocusNode = FocusNode();
  final FocusNode _lastNameFocusNode = FocusNode();
  final FocusNode _genderFocusNode = FocusNode();
  final FocusNode _birthDateFocusNode = FocusNode();
  final FocusNode _occupationFocusNode = FocusNode();
  final FocusNode _companyFocusNode = FocusNode();
  final FocusNode _departmentFocusNode = FocusNode();
  final FocusNode _jobTitleFocusNode = FocusNode();
  final FocusNode _addressFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _cellPhoneFocusNode = FocusNode();

  String? _firstNameError;
  String? _lastNameError;
  String? _genderError;
  String? _birthDateError;
  String? _occupationError;
  String? _companyError;
  String? _departmentError;
  String? _jobTitleError;
  String? _addressError;
  String? _emailError;
  String? _cellPhoneError;

  bool _wasSubmitted = false;

  @override
  void initState() {
    super.initState();

    _firstNameController = widget.firstNameController ?? TextEditingController();
    _lastNameController = widget.lastNameController ?? TextEditingController();
    _genderController = widget.genderController ?? TextEditingController();
    _birthDateController = widget.birthDateController ?? TextEditingController();
    _occupationController = widget.occupationController ?? TextEditingController();
    _companyController = widget.companyController ?? TextEditingController();
    _departmentController = widget.departmentController ?? TextEditingController();
    _jobTitleController = widget.jobTitleController ?? TextEditingController();
    _addressController = widget.addressController ?? TextEditingController();
    _emailController = widget.emailController ?? TextEditingController();
    _cellPhoneController = widget.cellPhoneController ?? TextEditingController();

    _firstNameController.addListener(_validateFirstName);
    _lastNameController.addListener(_validateLastName);
    _genderController.addListener(_validateGender);
    _birthDateController.addListener(_validateBirthDate);
    _occupationController.addListener(_validateOccupation);
    _companyController.addListener(_validateCompany);
    _departmentController.addListener(_validateDepartment);
    _jobTitleController.addListener(_validateJobTitle);
    _addressController.addListener(_validateAddress);
    _emailController.addListener(_validateEmail);
    _cellPhoneController.addListener(_validateCellPhone);
  }

  void _validateFirstName() {
    if (!_wasSubmitted) return;
    setState(() {
      final text = _firstNameController.text;
      if (text.isEmpty) {
        _firstNameError = '* Required';
      } else if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(text)) {
        _firstNameError = '* Only letters';
      } else {
        _firstNameError = null;
      }
    });
  }

  void _validateLastName() {
    if (!_wasSubmitted) return;
    setState(() {
      final text = _lastNameController.text;
      if (text.isEmpty) {
        _lastNameError = '* Required';
      } else if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(text)) {
        _lastNameError = '* Only letters';
      } else {
        _lastNameError = null;
      }
    });
  }

  void _validateGender() {
    if (!_wasSubmitted) return;
    setState(() {
      final text = _genderController.text;
      if (text.isEmpty) {
        _genderError = '* Required';
      } else if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(text)) {
        _genderError = '* Only letters';
      } else {
        _genderError = null;
      }
    });
  }

  void _validateBirthDate() {
    if (!_wasSubmitted) return;
    setState(() {
      final text = _birthDateController.text;
      if (text.isEmpty) {
        _birthDateError = '* Required';
      } else if (!RegExp(r'^[0-9\s\-_/]+$').hasMatch(text)) {
        _birthDateError = '* Use numbers, -, _, / or space';
      } else {
        _birthDateError = null;
      }
    });
  }

  void _validateOccupation() {
    if (!_wasSubmitted) return;
    setState(() {
      final text = _occupationController.text;
      if (text.isEmpty) {
        _occupationError = '* Required';
      } else if (text.length < 2) {
        _occupationError = '* Too short';
      } else {
        _occupationError = null;
      }
    });
  }

  void _validateCompany() {
    if (!_wasSubmitted) return;
    setState(() {
      final text = _companyController.text;
      if (text.isEmpty) {
        _companyError = '* Required';
      } else if (text.length < 2) {
        _companyError = '* Too short';
      } else {
        _companyError = null;
      }
    });
  }

  void _validateDepartment() {
    if (!_wasSubmitted) return;
    setState(() {
      final text = _departmentController.text;
      if (text.isEmpty) {
        _departmentError = '* Required';
      } else if (text.length < 2) {
        _departmentError = '* Too short';
      } else {
        _departmentError = null;
      }
    });
  }

  void _validateJobTitle() {
    if (!_wasSubmitted) return;
    setState(() {
      final text = _jobTitleController.text;
      if (text.isEmpty) {
        _jobTitleError = '* Required';
      } else if (text.length < 2) {
        _jobTitleError = '* Too short';
      } else {
        _jobTitleError = null;
      }
    });
  }

  void _validateAddress() {
    if (!_wasSubmitted) return;
    setState(() {
      final text = _addressController.text;
      if (text.isEmpty) {
        _addressError = '* Required';
      } else if (text.length < 5) {
        _addressError = '* Too short';
      } else {
        _addressError = null;
      }
    });
  }

  void _validateEmail() {
    if (!_wasSubmitted) return;
    setState(() {
      final text = _emailController.text;

      if (text.isEmpty) {
        _emailError = '* Required';
      }
      else if (!text.endsWith('@gmail.com')) {
        _emailError = '* Must be @gmail.com';
      }
      else if (text == '@gmail.com') {
        _emailError = '* Enter email before @gmail.com';
      }
      else if (text.indexOf('@') != text.lastIndexOf('@')) {
        _emailError = '* Invalid email';
      }
      else if (text.contains(' ')) {
        _emailError = '* No spaces allowed';
      }
      else {
        _emailError = null;
      }
    });
  }

  void _validateCellPhone() {
    if (!_wasSubmitted) return;
    setState(() {
      final text = _cellPhoneController.text;
      final cleaned = text.replaceAll(RegExp(r'[\s\-]'), '');

      if (text.isEmpty) {
        _cellPhoneError = '* Required';
      } else if (!RegExp(r'^[\d\s\-+]+$').hasMatch(text)) {
        _cellPhoneError = '* Only numbers';
      } else if (cleaned.length < 10) {
        _cellPhoneError = '* Need at least 10 digits';
      } else {
        _cellPhoneError = null;
      }
    });
  }

  bool validateAndSave() {
    setState(() {
      _wasSubmitted = true;
    });

    _validateFirstName();
    _validateLastName();
    _validateGender();
    _validateBirthDate();
    _validateOccupation();
    _validateCompany();
    _validateDepartment();
    _validateJobTitle();
    _validateAddress();
    _validateEmail();
    _validateCellPhone();

    if (_firstNameError == null &&
        _lastNameError == null &&
        _genderError == null &&
        _birthDateError == null &&
        _occupationError == null &&
        _companyError == null &&
        _departmentError == null &&
        _jobTitleError == null &&
        _addressError == null &&
        _emailError == null &&
        _cellPhoneError == null) {

      final identity = Identity(
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        gender: _genderController.text,
        birthDate: _birthDateController.text,
        occupation: _occupationController.text,
        company: _companyController.text,
        department: _departmentController.text,
        jobTitle: _jobTitleController.text,
        address: _addressController.text,
        email: _emailController.text,
        cellPhone: _cellPhoneController.text,
      );

      if (widget.onSave != null) {
        widget.onSave!(identity);
      }

      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 22),
                  Center(
                    child: Column(
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: const Color(0xFF15161A),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withOpacity(0.07),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 10,
                                spreadRadius: 2,
                                offset: const Offset(0, 4),
                              ),
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 15,
                                spreadRadius: 1,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Container(
                              width: 80,
                              height: 70,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black,
                                    blurRadius: 10,
                                    spreadRadius: -12,
                                    offset: const Offset(0, 0),
                                  ),
                                ],
                              ),
                              child: Image.asset(
                                'assets/images/pic.png',
                                width: 80,
                                height: 80,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 80,
                                    height: 80,
                                    color: Colors.transparent,
                                    child: const Icon(
                                      Icons.person,
                                      color: AppColors.buttonBlue,
                                      size: 50,
                                    ),
                                  );
                                },
                                color: AppColors.buttonBlue,
                                colorBlendMode: BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Identity',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Image.asset(
                                  'assets/images/pencil.png',
                                  width: 15,
                                  height: 15,
                                  color: Colors.white,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                      size: 15,
                                    );
                                  },
                                ),
                                Positioned(
                                  bottom: -4,
                                  right: 0,
                                  child: Text(
                                    '_',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 34),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLegendField(
                          label: 'First Name',
                          hint: 'Type the first name',
                          controller: _firstNameController,
                          errorText: _firstNameError,
                          onChanged: _validateFirstName,
                        ),
                        const SizedBox(height: 26),
                        _buildLegendField(
                          label: 'Last Name',
                          hint: 'Type the last name',
                          controller: _lastNameController,
                          errorText: _lastNameError,
                          onChanged: _validateLastName,
                        ),
                        const SizedBox(height: 26),
                        _buildLegendField(
                          label: 'Gender',
                          hint: 'Type the gender',
                          controller: _genderController,
                          errorText: _genderError,
                          onChanged: _validateGender,
                        ),
                        const SizedBox(height: 26),
                        _buildLegendField(
                          label: 'Birth Date',
                          hint: 'DD-MM-YYYY or DD/MM/YYYY',
                          controller: _birthDateController,
                          errorText: _birthDateError,
                          onChanged: _validateBirthDate,
                        ),
                        const SizedBox(height: 26),
                        _buildLegendField(
                          label: 'Occupation',
                          hint: 'Enter occupation',
                          controller: _occupationController,
                          errorText: _occupationError,
                          onChanged: _validateOccupation,
                        ),
                        const SizedBox(height: 26),
                        _buildLegendField(
                          label: 'Company',
                          hint: 'Enter company',
                          controller: _companyController,
                          errorText: _companyError,
                          onChanged: _validateCompany,
                        ),
                        const SizedBox(height: 26),
                        _buildLegendField(
                          label: 'Department',
                          hint: 'Enter department',
                          controller: _departmentController,
                          errorText: _departmentError,
                          onChanged: _validateDepartment,
                        ),
                        const SizedBox(height: 26),
                        _buildLegendField(
                          label: 'Job Title',
                          hint: 'Enter job title',
                          controller: _jobTitleController,
                          errorText: _jobTitleError,
                          onChanged: _validateJobTitle,
                        ),
                        const SizedBox(height: 26),
                        _buildLegendField(
                          label: 'Address',
                          hint: 'Enter address',
                          controller: _addressController,
                          errorText: _addressError,
                          onChanged: _validateAddress,
                        ),
                        const SizedBox(height: 26),
                        _buildLegendField(
                          label: 'E-mail',
                          hint: 'Enter e-mail address',
                          controller: _emailController,
                          errorText: _emailError,
                          onChanged: _validateEmail,
                        ),
                        const SizedBox(height: 26),
                        _buildLegendField(
                          label: 'Cell phone',
                          hint: '+92 000 0000000',
                          controller: _cellPhoneController,
                          errorText: _cellPhoneError,
                          onChanged: _validateCellPhone,
                        ),
                        const SizedBox(height: 28),
                        if (widget.bottomWidget != null) ...[
                          const SizedBox(height: 40),
                          widget.bottomWidget!,
                          const SizedBox(height: 10),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCopyIcon(String textToCopy) {
    return Container(
      width: 24,
      height: 24,
      margin: const EdgeInsets.only(right: 0),
      child: IconButton(
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        icon: Image.asset(
          'assets/images/copy.png',
          width: 22,
          height: 22,
          errorBuilder: (context, error, stackTrace) {
            return Icon(
              Icons.copy,
              color: Colors.white.withOpacity(0.6),
              size: 20,
            );
          },
        ),
        onPressed: () {
          Clipboard.setData(ClipboardData(text: textToCopy));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Copied to clipboard',
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 1),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLegendField({
    required String label,
    required String hint,
    TextEditingController? controller,
    bool isNumber = false,
    int? maxLength,
    String? errorText,
    VoidCallback? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: errorText != null ? Colors.red : Colors.white.withOpacity(0.3),
                  width: errorText != null ? 1.5 : 1,
                ),
              ),
              child: TextFormField(
                controller: controller,
                maxLength: maxLength,
                keyboardType: isNumber ? TextInputType.number : TextInputType.text,
                style: const TextStyle(color: Colors.white),
                validator: (value) => null,
                onChanged: (_) {
                  if (onChanged != null) {
                    onChanged();
                  }
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 14, fontWeight: FontWeight(400)),
                  border: InputBorder.none,
                  counterText: '',
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  suffixIcon: widget.showCopyIcons && controller != null && controller.text.isNotEmpty
                      ? _buildCopyIcon(controller.text)
                      : null,
                  errorStyle: const TextStyle(height: 0),
                ),
              ),
            ),
            Positioned(
              top: -12,
              left: 15,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                color: const Color(0xFF0B0D11),
                child: Text(
                  label,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
        if (errorText != null && errorText.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 4),
            child: Text(
              errorText,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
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

    _firstNameFocusNode.dispose();
    _lastNameFocusNode.dispose();
    _genderFocusNode.dispose();
    _birthDateFocusNode.dispose();
    _occupationFocusNode.dispose();
    _companyFocusNode.dispose();
    _departmentFocusNode.dispose();
    _jobTitleFocusNode.dispose();
    _addressFocusNode.dispose();
    _emailFocusNode.dispose();
    _cellPhoneFocusNode.dispose();

    super.dispose();
  }
}