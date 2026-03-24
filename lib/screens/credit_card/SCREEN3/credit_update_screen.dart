import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/colors.dart';
import '../../common_widgets/custom_app_bar.dart';
import '../../common_widgets/credit_card_form.dart';
import '../../../models/credit_card_model.dart';
import '../../../providers/credit_provider.dart';
import '../SCREEN1/credit_list_screen.dart';

class CreditUpdateScreen extends StatefulWidget {
  final CreditCard card;
  final int index;

  const CreditUpdateScreen({
    super.key,
    required this.card,
    required this.index,
  });

  @override
  State<CreditUpdateScreen> createState() => _CreditUpdateScreenState();
}

class _CreditUpdateScreenState extends State<CreditUpdateScreen> {
  late TextEditingController _nameController;
  late TextEditingController _numberController;
  late TextEditingController _monthController;
  late TextEditingController _yearController;
  late TextEditingController _cvvController;
  late TextEditingController _pinController;
  late TextEditingController _zipController;
  late String _selectedCardType;
  late bool _isFavorite;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final GlobalKey<CreditCardFormState> _creditFormKey = GlobalKey<CreditCardFormState>();

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _isFavorite = widget.card.isFavorite;
    _nameController = TextEditingController(text: widget.card.holderName);
    _numberController = TextEditingController(text: widget.card.cardNumber);
    _monthController = TextEditingController(text: widget.card.expiryMonth);
    _yearController = TextEditingController(text: widget.card.expiryYear);
    _cvvController = TextEditingController(text: widget.card.cvv);
    _pinController = TextEditingController(text: widget.card.pin);
    _zipController = TextEditingController(text: widget.card.zipCode);
    _selectedCardType = widget.card.cardType;
  }

  Future<void> _saveToPrefs(CreditCard updatedCard) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('card_${widget.index}_name', updatedCard.holderName);
      await prefs.setString('card_${widget.index}_number', updatedCard.cardNumber);
      await prefs.setString('card_${widget.index}_type', updatedCard.cardType);
      await prefs.setString('card_${widget.index}_expiry', '${updatedCard.expiryMonth}/${updatedCard.expiryYear}');
      await prefs.setString('card_${widget.index}_cvv', updatedCard.cvv);
      await prefs.setString('card_${widget.index}_pin', updatedCard.pin);
      await prefs.setString('card_${widget.index}_zip', updatedCard.zipCode);
      await prefs.setString('last_updated_card', updatedCard.cardNumber);
    } catch (e) {
      print('Error saving to prefs: $e');
    }
  }

  void _handleUpdate(CreditCard updatedCard) {

    final cardWithFavorite = CreditCard(
      holderName: updatedCard.holderName,
      cardNumber: updatedCard.cardNumber,
      cardType: updatedCard.cardType,
      expiryMonth: updatedCard.expiryMonth,
      expiryYear: updatedCard.expiryYear,
      cvv: updatedCard.cvv,
      pin: updatedCard.pin,
      zipCode: updatedCard.zipCode,
      isFavorite: _isFavorite,
    );

    final provider = Provider.of<CreditProvider>(context, listen: false);
    provider.updateCard(widget.index, cardWithFavorite);

    _saveToPrefs(cardWithFavorite);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Card Updated Successfully!',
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
    if (_creditFormKey.currentState?.validateAndSave() ?? false) {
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
              child: CreditCardForm(
                key: _creditFormKey,
                formKey: _formKey,
                showCopyIcons: true,
                nameController: _nameController,
                cardNumberController: _numberController,
                expiryMonthController: _monthController,
                expiryYearController: _yearController,
                cvvController: _cvvController,
                pinController: _pinController,
                zipController: _zipController,
                initialCardType: _selectedCardType,
                onSave: _handleUpdate,
                bottomWidget: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.buttonBlue,
                      borderRadius: BorderRadius.circular(120),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _onUpdateButtonPressed,
                        borderRadius: BorderRadius.circular(25),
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
                                    'assets/images/update.png',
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
                                  'Update',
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
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    _monthController.dispose();
    _yearController.dispose();
    _cvvController.dispose();
    _pinController.dispose();
    _zipController.dispose();
    super.dispose();
  }
}