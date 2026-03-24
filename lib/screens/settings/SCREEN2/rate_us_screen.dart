import 'package:flutter/material.dart';
import '../../../utils/colors.dart';
import '../../common_widgets/custom_app_bar.dart';
import '../../common_widgets/custom_divider.dart';

class RateUsScreen extends StatefulWidget {
  const RateUsScreen({super.key});

  @override
  State<RateUsScreen> createState() => _RateUsScreenState();
}

class _RateUsScreenState extends State<RateUsScreen> with SingleTickerProviderStateMixin {
  int _selectedRating = 0;
  bool _showThankYou = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<String> _ratingLabels = ['Poor', 'Fair', 'Good', 'Very Good', 'Excellent'];
  final List<Color> _starColors = [
    Colors.orange,
    Colors.orange,
    AppColors.buttonBlue,
    AppColors.buttonBlue,
    Colors.amber,
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleRating(int rating) {
    setState(() {
      _selectedRating = rating;
      _showThankYou = false;
    });
    _animationController.forward(from: 0);
  }

  void _submitRating() {
    if (_selectedRating > 0) {
      setState(() => _showThankYou = true);

      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) setState(() => _showThankYou = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.transparent,
              child: Stack(
                children: [
                  CustomAppBar(
                    onBackPressed: () => Navigator.pop(context),
                    rightButtonText: 'Pro',
                    centerTitle: true,
                  ),
                  const Positioned.fill(
                    top: 8,
                    right: 35,
                    child: Center(
                      child: Text(
                        'Rate Us',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const CustomDivider(),

            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: AppColors.buttonBlue.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.star_rounded,
                            color: _selectedRating > 0
                                ? _starColors[_selectedRating - 1]
                                : AppColors.buttonBlue,
                            size: 50,
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          'Rate Our App',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(
                            color: _selectedRating > 0
                                ? _starColors[_selectedRating - 1].withOpacity(0.1)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _selectedRating == 0
                                ? 'Tap a star to rate'
                                : _ratingLabels[_selectedRating - 1],
                            style: TextStyle(
                              color: _selectedRating > 0
                                  ? _starColors[_selectedRating - 1]
                                  : AppColors.textGrey,
                              fontSize: 15,
                              fontWeight: _selectedRating > 0 ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),

                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.03),
                            borderRadius: BorderRadius.circular(40),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.05),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(5, (index) {
                              int rating = index + 1;
                              return GestureDetector(
                                onTap: () => _handleRating(rating),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  margin: const EdgeInsets.symmetric(horizontal: 6),
                                  transform: Matrix4.identity()
                                    ..scale(_selectedRating == rating ? 1.1 : 1.0),
                                  child: Icon(
                                    rating <= _selectedRating
                                        ? Icons.star_rounded
                                        : Icons.star_border_rounded,
                                    color: rating <= _selectedRating
                                        ? _starColors[index]
                                        : Colors.white.withOpacity(0.2),
                                    size: 32,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),

                        const SizedBox(height: 40),

                        if (!_showThankYou && _selectedRating > 0)
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: Container(
                              width: 200,
                              height: 48,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: _starColors[_selectedRating - 1].withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                onPressed: _submitRating,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _starColors[_selectedRating - 1],
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                child: const Text(
                                  'Submit',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),

                        if (_showThankYou)
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 16,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(40),
                                border: Border.all(
                                  color: Colors.green.withOpacity(0.3),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.green.withOpacity(0.1),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Colors.green.withOpacity(0.2),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.check_circle,
                                      color: Colors.green,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    'Thank you! You rated us $_selectedRating star${_selectedRating > 1 ? 's' : ''}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                        const SizedBox(height: 24),

                        if (!_showThankYou)
                          Container(
                            width: 180,
                            height: 44,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: AppColors.buttonBlue,
                                width: 1.5,
                              ),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(30),
                                onTap: () => Navigator.pop(context),
                                child: Center(
                                  child: Text(
                                    'Remind me later',
                                    style: TextStyle(
                                      color: AppColors.buttonBlue,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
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
}