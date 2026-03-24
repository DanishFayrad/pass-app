import 'package:flutter/material.dart';
import 'widgets/card_details_dialog.dart';
import 'package:provider/provider.dart';
import '../../../utils/colors.dart';
import '../../common_widgets/custom_app_bar.dart';
import '../../common_widgets/custom_divider.dart';
import '../../common_widgets/custom_button.dart';
import '../../../providers/credit_provider.dart';
import 'widgets/empty_state_widget.dart';
import '../SCREEN2/credit_add_screen.dart';
import '../SCREEN3/credit_update_screen.dart';

class CreditListScreen extends StatelessWidget {
  const CreditListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Consumer<CreditProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                CustomAppBar(
                  title: 'Credit Card',
                  onBackPressed: () {
                    Navigator.pop(context);
                  },
                  rightButtonText: 'Pro',
                ),
                const CustomDivider(),
                Expanded(
                  child: provider.cards.isEmpty
                      ? const EmptyStateWidget()
                      : _buildCardList(provider),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: CustomButton(
                    text: 'Add Credit Card',
                    icon: Icons.add,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreditAddScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildCardList(CreditProvider provider) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 35, bottom: 16, left: 16, right: 16),
      itemCount: provider.cards.length,
      itemBuilder: (context, index) {
        final card = provider.cards[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.22),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withOpacity(0.07),
              width: 1,
            ),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.only(left: 12, right: 8, top: 5, bottom: 5),

            leading: Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.white.withOpacity(0.07),
                ),
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/card.png',
                  width: 35,
                  height: 35,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.credit_card,
                      color: AppColors.buttonBlue,
                      size: 25,
                    );
                  },
                ),
              ),
            ),

            title: Text(
              card.holderName,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    provider.toggleFavorite(index, !card.isFavorite);
                  },
                  child: Icon(
                    card.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: card.isFavorite ? Colors.red : Colors.white.withOpacity(0.7),
                    size: 20,
                  ),
                ),

                const SizedBox(width: 0),
                GestureDetector(
                  onTapDown: (details) async {
                    final selected = await showMenu(
                      context: context,
                      position: RelativeRect.fromLTRB(
                        details.globalPosition.dx,
                        details.globalPosition.dy,
                        0,
                        0,
                      ),
                      color: AppColors.containerBg,
                      items: [
                        const PopupMenuItem(
                          value: 'details',
                          height: 40,
                          child: Row(
                            children: [
                              Icon(Icons.info, color: AppColors.buttonBlue, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'View Details',
                                style: TextStyle(color: AppColors.textWhite),
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'edit',
                          height: 40,
                          child: Row(
                            children: [
                              Icon(Icons.edit, color: AppColors.buttonBlue, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'Edit Card',
                                style: TextStyle(color: AppColors.textWhite),
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          height: 40,
                          child: Row(
                            children: [
                              Icon(Icons.delete, color: Colors.red, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'Delete',
                                style: TextStyle(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );

                    if (selected == 'details') {
                      showDialog(
                        context: context,
                        builder: (ctx) => CardDetailsDialog(
                          card: card,
                          index: index,
                        ),
                      );
                    }
                    else if (selected == 'edit') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreditUpdateScreen(
                            card: card,
                            index: index,
                          ),
                        ),
                      );
                    }
                    else if (selected == 'delete') {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: AppColors.containerBg,
                          title: const Text(
                            'Delete Card',
                            style: TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 18,
                                fontWeight: FontWeight.w600),
                          ),
                          content: const Text(
                            'Are you sure you want to delete this card?',
                            style: TextStyle(color: AppColors.textGrey, fontSize: 14),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text(
                                'Cancel',
                                style: TextStyle(color: AppColors.textGrey),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                final provider =
                                Provider.of<CreditProvider>(context, listen: false);
                                provider.deleteCard(index);
                                Navigator.pop(ctx);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Card deleted successfully',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              },
                              child: const Text(
                                'Delete',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                  child: Icon(
                    Icons.more_vert,
                    color: Colors.white.withOpacity(0.7),
                    size: 21,
                  ),
                ),
              ],
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => CardDetailsDialog(
                  card: card,
                  index: index,
                ),
              );
            },
          ),
        );
      },
    );
  }
}