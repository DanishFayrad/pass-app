  import 'package:flutter/material.dart';
  import 'package:provider/provider.dart';
  import '../../utils/colors.dart';
  import '../../models/credit_card_model.dart';
  import '../../../providers/credit_provider.dart';
  import 'package:password_manager/screens/credit_card/SCREEN1/credit_list_screen.dart';
  import 'package:flutter/services.dart';



  class CreditCardForm extends StatefulWidget {
    final Widget? bottomWidget;
    final GlobalKey<FormState> formKey;
    final TextEditingController? nameController;
    final TextEditingController? cardNumberController;
    final TextEditingController? expiryMonthController;
    final TextEditingController? expiryYearController;
    final TextEditingController? cvvController;
    final TextEditingController? pinController;
    final TextEditingController? zipController;
    final String? initialCardType;
    final bool showCopyIcons;
    final Function(CreditCard)? onSave;

    const CreditCardForm({
      super.key,
      this.bottomWidget,
      required this.formKey,
      this.nameController,
      this.cardNumberController,
      this.expiryMonthController,
      this.expiryYearController,
      this.cvvController,
      this.pinController,
      this.zipController,
      this.initialCardType,
      this.onSave,
      this.showCopyIcons = false,
    });

    @override
    State<CreditCardForm> createState() => CreditCardFormState();
  }

  class CreditCardFormState extends State<CreditCardForm> {
    bool _obscureCardNumber = true;

    late final TextEditingController _nameController;
    late final TextEditingController _cardNumberController;
    late final TextEditingController _expiryMonthController;
    late final TextEditingController _expiryYearController;
    late final TextEditingController _cvvController;
    late final TextEditingController _pinController;
    late final TextEditingController _zipController;
    final FocusNode _expiryMonthFocusNode = FocusNode();
    final FocusNode _expiryYearFocusNode = FocusNode();
    final FocusNode _cvvFocusNode = FocusNode();

    String? _selectedCardType;
    String? _nameError;
    String? _cardNumberError;
    String? _expiryError;
    String? _pinError;
    String? _zipError;

    bool _wasSubmitted = false;
    @override
    void initState() {
      super.initState();

      _nameController = widget.nameController ?? TextEditingController();
      _cardNumberController = widget.cardNumberController ?? TextEditingController();
      _expiryMonthController = widget.expiryMonthController ?? TextEditingController();
      _expiryYearController = widget.expiryYearController ?? TextEditingController();
      _cvvController = widget.cvvController ?? TextEditingController();
      _pinController = widget.pinController ?? TextEditingController();
      _zipController = widget.zipController ?? TextEditingController();

      _selectedCardType = widget.initialCardType;


      _expiryMonthController.addListener(_validateExpiryFields);
      _expiryYearController.addListener(_validateExpiryFields);
      _cvvController.addListener(_validateExpiryFields);
      _nameController.addListener(_validateNameField);
      _cardNumberController.addListener(_validateCardNumberField);
      _pinController.addListener(_validatePinField);
      _zipController.addListener(_validateZipField);
    }

    void _validateNameField() {
      if (!_wasSubmitted) return;
      setState(() {
        final text = _nameController.text;
        if (text.isEmpty) {
          _nameError = '* Required';
        } else if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(text)) {
          _nameError = '* Only letters';
        } else {
          _nameError = null;
        }
      });
    }

    void _validateCardNumberField() {
      if (!_wasSubmitted) return;
      setState(() {
        final text = _cardNumberController.text;
        if (text.isEmpty) {
          _cardNumberError = '* Required';
        } else if (text.length != 16) {
          _cardNumberError = '* Must be 16 digits';
        } else if (!RegExp(r'^\d+$').hasMatch(text)) {
          _cardNumberError = '* Only numbers';
        } else {
          _cardNumberError = null;
        }
      });
    }

    void _validateExpiryFields() {
      if (!_wasSubmitted) return;
      setState(() {
        final month = _expiryMonthController.text;
        final year = _expiryYearController.text;
        final cvv = _cvvController.text;

        if (month.isEmpty || year.isEmpty || cvv.isEmpty) {
          _expiryError = '* Required';
        } else if (!RegExp(r'^\d+$').hasMatch(month) ||
            !RegExp(r'^\d+$').hasMatch(year) ||
            !RegExp(r'^\d+$').hasMatch(cvv)) {
          _expiryError = '* Only numbers';
        } else {
          _expiryError = null;
        }
      });
    }

    void _validatePinField() {
      if (!_wasSubmitted) return;
      setState(() {
        final text = _pinController.text;
        if (text.isEmpty) {
          _pinError = '* Required';
        } else if (!RegExp(r'^\d+$').hasMatch(text)) {
          _pinError = '* Only numbers';
        } else {
          _pinError = null;
        }
      });
    }

    void _validateZipField() {
      if (!_wasSubmitted) return;
      setState(() {
        final text = _zipController.text;
        if (text.isEmpty) {
          _zipError = '* Required';
        } else if (!RegExp(r'^\d+$').hasMatch(text)) {
          _zipError = '* Only numbers';
        } else {
          _zipError = null;
        }
      });
    }

    bool validateAndSave() {
      setState(() {
        _wasSubmitted = true;
      });

      _validateNameField();
      _validateCardNumberField();
      _validateExpiryFields();
      _validatePinField();
      _validateZipField();

      if (_nameError == null &&
          _cardNumberError == null &&
          _expiryError == null &&
          _pinError == null &&
          _zipError == null &&
          _selectedCardType != null) {

        final card = CreditCard(
          holderName: _nameController.text,
          cardNumber: _cardNumberController.text,
          cardType: _selectedCardType ?? 'Visa',
          expiryMonth: _expiryMonthController.text,
          expiryYear: _expiryYearController.text,
          cvv: _cvvController.text,
          pin: _pinController.text,
          zipCode: _zipController.text,
        );

        if (widget.onSave != null) {
          widget.onSave!(card);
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
                padding: const EdgeInsets.all(16),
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
                                  'assets/images/card.png',
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      width: 80,
                                      height: 80,
                                      color: Colors.transparent,
                                      child: const Icon(
                                        Icons.credit_card,
                                        color: Colors.white54,
                                        size: 50,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Credit Card',
                                style: TextStyle(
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

                    const SizedBox(height: 28),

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
                            label: 'Card Holder Name',
                            hint: 'Type the card holder name',
                            controller: _nameController,
                            errorText: _nameError,
                            onChanged: _validateNameField,
                          ),
                          const SizedBox(height: 26),

                          _buildLegendField(
                            label: 'Card Number',
                            hint: '0000 0000 0000 0000',
                            isNumber: true,
                            showVisibilityIcon: !widget.showCopyIcons,
                            controller: _cardNumberController,
                            obscureText: _obscureCardNumber && !widget.showCopyIcons,
                            maxLength: 16,
                            errorText: _cardNumberError,
                            onChanged: _validateCardNumberField,
                            onVisibilityPressed: () {
                              setState(() {
                                _obscureCardNumber = !_obscureCardNumber;
                              });
                            },
                          ),
                          const SizedBox(height: 20),

                          _buildLegendDropdown(
                            label: 'Card Type',
                            value: _selectedCardType,
                            hint: 'Choose the card type',
                            items: ['Visa', 'Mastercard', 'American Express', 'Discover'],
                            onChanged: (value) {
                              setState(() {
                                _selectedCardType = value;
                              });
                            },
                            showError: _wasSubmitted && _selectedCardType == null,
                          ),
                          const SizedBox(height: 28),

                          _buildExpiryRow(),
                          const SizedBox(height: 28),

                          _buildLegendField(
                            label: 'PIN',
                            hint: 'Type the card PIN',
                            isNumber: true,
                            maxLength: 4,
                            controller: _pinController,
                            errorText: _pinError,
                            onChanged: _validatePinField,
                          ),
                          const SizedBox(height: 30),

                          _buildLegendField(
                            label: 'Postal or Zip Code',
                            hint: 'Type the card zip code',
                            isNumber: true,
                            controller: _zipController,
                            errorText: _zipError,
                            onChanged: _validateZipField,
                          ),
                          const SizedBox(height: 28),

                          if (widget.bottomWidget != null) ...[
                            const SizedBox(height: 20),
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

    Widget _buildExpiryRow() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              GestureDetector(
                onTap: () {
                  FocusScope.of(context).requestFocus(_expiryMonthFocusNode);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: _expiryError != null ? Colors.red : Colors.white.withOpacity(0.4),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 30,
                        child: _buildExpiryTextField(
                          'MM',
                          controller: _expiryMonthController,
                          focusNode: _expiryMonthFocusNode,
                          onChanged: (v) {
                            _validateExpiryFields();
                            if (v.length == 2) {
                              FocusScope.of(context).requestFocus(_expiryYearFocusNode);
                            }
                          },
                        ),
                      ),

                      const Text('/', style: TextStyle(color: Colors.white70, fontSize: 16)),
                      const SizedBox(width: 4),

                      SizedBox(
                        width: 24,
                        child: _buildExpiryTextField(
                          'YY',
                          controller: _expiryYearController,
                          focusNode: _expiryYearFocusNode,
                          onChanged: (v) {
                            _validateExpiryFields();
                            if (v.length == 2) {
                              FocusScope.of(context).requestFocus(_cvvFocusNode);
                            }
                          },
                        ),
                      ),

                      const Text('-', style: TextStyle(color: Colors.white70, fontSize: 16)),
                      const SizedBox(width: 6),

                      SizedBox(
                        width: 45,
                        child: _buildExpiryTextField(
                          'CVV',
                          controller: _cvvController,
                          focusNode: _cvvFocusNode,
                          maxLength: 3,
                          onChanged: (v) {
                            _validateExpiryFields();
                          },
                        ),
                      ),

                      const Spacer(),

                      if (widget.showCopyIcons &&
                          _expiryMonthController.text.isNotEmpty &&
                          _expiryYearController.text.isNotEmpty &&
                          _cvvController.text.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _buildCopyIcon('${_expiryMonthController.text}/${_expiryYearController.text} - ${_cvvController.text}'),
                        ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: -12,
                left: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  color: const Color(0xFF0B0D11),
                  child: Text(
                    'Expiry Month / Year - CVV',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (_expiryError != null)
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 4),
              child: Text(
                _expiryError!,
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
    Widget _buildExpiryTextField(
        String hint, {
          required TextEditingController controller,
          required FocusNode focusNode,
          int maxLength = 2,
          void Function(String)? onChanged,
        }) {
      return TextFormField(
        controller: controller,
        focusNode: focusNode,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
        ),
        keyboardType: TextInputType.number,
        maxLength: maxLength,
        textAlign: TextAlign.left,
        onChanged: onChanged,
        validator: (value) => null,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.white.withOpacity(0.4),
            fontSize: 14,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
          counterText: '',
          isDense: true,
        ),
      );
    }

    Widget _buildLegendField({
      required String label,
      required String hint,
      TextEditingController? controller,
      bool isNumber = false,
      bool obscureText = false,
      bool showVisibilityIcon = false,
      int? maxLength,
      String? errorText,
      VoidCallback? onVisibilityPressed,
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
                    color: errorText != null ? Colors.red : Colors.white.withOpacity(0.4),
                    width: errorText != null ? 1.5 : 1,
                  ),
                ),
                child: TextFormField(
                  controller: controller,
                  obscureText: obscureText,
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
                    hintStyle: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 14),
                    border: InputBorder.none,
                    counterText: '',
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.showCopyIcons && controller != null && controller.text.isNotEmpty)
                          _buildCopyIcon(controller.text),
                        if (showVisibilityIcon)
                          IconButton(
                            icon: Icon(
                              obscureText ? Icons.visibility_off : Icons.visibility,
                              color: Colors.white.withOpacity(0.4),
                              size: 20,
                            ),
                            onPressed: onVisibilityPressed,
                          ),
                      ],
                    ),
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
                      fontSize: 12,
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

    Widget _buildLegendDropdown({
      required String label,
      required String? value,
      required String hint,
      required List<String> items,
      required void Function(String?) onChanged,
      bool showError = false,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 8, left: 0, right: 0),
                padding: const EdgeInsets.symmetric(horizontal: 04, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: showError ? Colors.red : Colors.white.withOpacity(0.4),
                    width: showError ? 1.5 : 1,
                  ),
                ),
                child: PopupMenuButton<String>(
                  initialValue: value,
                  onSelected: onChanged,
                  offset: const Offset(0, 8),
                  color: const Color(0xFF15161A),
                  elevation: 8,
                  constraints: BoxConstraints(
                    minWidth: MediaQuery.of(context).size.width - 60,
                    maxWidth: MediaQuery.of(context).size.width - 60,
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          value ?? hint,
                          style: TextStyle(
                            color: value != null
                                ? Colors.white
                                : Colors.white.withOpacity(0.4),
                            fontSize: 15,
                          ),
                        ),
                        Icon(
                          Icons.arrow_drop_down,
                          color: showError ? Colors.red : Colors.white.withOpacity(0.4),
                          size: 24,
                        ),
                      ],
                    ),
                  ),
                  itemBuilder: (BuildContext context) {
                    return items.map((String item) {
                      return PopupMenuItem<String>(
                        value: item,
                        height: 40,
                        child: Container(
                          width: double.infinity,
                          child: Text(
                            item,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      );
                    }).toList();
                  },
                ),
              ),
              Positioned(
                top: -2,
                left: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  color: const Color(0xFF0B0D11),
                  child: Text(
                    label,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),

          if (showError)
            const Padding(
              padding: EdgeInsets.only(left: 16, top: 4),
              child: Text(
                '* Required',
                style: TextStyle(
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
      _nameController.dispose();
      _cardNumberController.dispose();
      _expiryMonthController.dispose();
      _expiryYearController.dispose();
      _cvvController.dispose();
      _pinController.dispose();
      _zipController.dispose();

      _expiryMonthFocusNode.dispose();
      _expiryYearFocusNode.dispose();
      _cvvFocusNode.dispose();

      super.dispose();
    }
  }

