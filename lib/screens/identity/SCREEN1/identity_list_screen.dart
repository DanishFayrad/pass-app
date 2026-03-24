import 'package:flutter/material.dart';
import 'package:password_manager/screens/secure_note/SCREEN1/note_list_screen.dart';
import 'package:provider/provider.dart';
import '../../../utils/colors.dart';
import '../../common_widgets/custom_app_bar.dart';
import '../../common_widgets/custom_divider.dart';
import '../../common_widgets/custom_button.dart';
import '../../../providers/identity_provider.dart';
import 'widgets/identity_details_dialog.dart';
import 'widgets/empty_state_widget.dart';
import '../SCREEN2/identity_add_screen.dart';
import '../SCREEN3/identity_update_screen.dart';

class IdentityListScreen extends StatelessWidget {
  const IdentityListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Consumer<IdentityProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                CustomAppBar(
                  title: 'Identity',
                  onBackPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NoteListScreen(),
                      ),
                    );
                  },
                  rightButtonText: 'Pro',
                ),
                const CustomDivider(),
                Expanded(
                  child: provider.identities.isEmpty
                      ? const EmptyStateWidget()
                      : _buildIdentityList(provider),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: CustomButton(
                    text: 'Add Identity',
                    icon: Icons.add,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => IdentityAddScreen(),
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

  Widget _buildIdentityList(IdentityProvider provider) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 35, bottom: 16, left: 16, right: 16),
      itemCount: provider.identities.length,
      itemBuilder: (context, index) {
        final identity = provider.identities[index];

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
                  'assets/images/pic.png',
                  width: 28,
                  height: 28,
                  color: AppColors.buttonBlue,
                  colorBlendMode: BlendMode.srcIn,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.credit_card,
                      color: AppColors.buttonBlue,
                      size: 22,
                    );
                  },
                ),
              ),
            ),

            title: Text(
              identity.fullName,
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
                    provider.toggleFavorite(index, !identity.isFavorite);
                  },
                  child: Icon(
                    identity.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: identity.isFavorite ? Colors.red : Colors.white.withOpacity(0.7),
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
                                'Edit Identity',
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
                        builder: (ctx) => IdentityDetailsDialog(
                          identity: identity,
                          index: index,
                        ),
                      );
                    }
                    else if (selected == 'edit') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => IdentityUpdateScreen(
                            identity: identity,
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
                            'Delete Identity',
                            style: TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 18,
                                fontWeight: FontWeight.w600),
                          ),
                          content: const Text(
                            'Are you sure you want to delete this identity?',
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
                                Provider.of<IdentityProvider>(context, listen: false);
                                provider.deleteIdentity(index);
                                Navigator.pop(ctx);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Identity deleted successfully',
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
                builder: (ctx) => IdentityDetailsDialog(
                  identity: identity,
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