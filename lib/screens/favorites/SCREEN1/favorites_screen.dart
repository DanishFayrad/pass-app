import 'package:flutter/material.dart';
import 'package:password_manager/screens/common_widgets/custom_divider.dart';
import 'package:password_manager/screens/settings/SCREEN1/settings_screen.dart';
import 'package:provider/provider.dart';
import '../../../utils/colors.dart';
import '../../common_widgets/custom_app_bar.dart';
import '../../../providers/credit_provider.dart';
import '../../../providers/identity_provider.dart';
import '../../../providers/secure_note_provider.dart';
import '../../../providers/favorite_provider.dart';
import '../../../models/favorite_model.dart';
import '../../credit_card/SCREEN1/credit_list_screen.dart';
import '../../identity/SCREEN1/identity_list_screen.dart';
import '../../secure_note/SCREEN1/note_list_screen.dart';
import 'widgets/empty_favorites_widget.dart';
import '../../common_widgets/custom_bottom_navbar.dart';
import '../../settings/SCREEN1/settings_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen>
    with SingleTickerProviderStateMixin {

  void _onBottomItemTapped(int index) {
    if (index == 2) {
    }

    if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SettingsScreen(),
        ),
      );
    }
  }

  void _showRemoveConfirmationDialog(BuildContext context, FavoriteItem item) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.containerBg,
        title: const Text(
          'Remove from Favorites',
          style: TextStyle(
            color: AppColors.textWhite,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Remove "${item.title}" from favorites?',
          style: const TextStyle(color: AppColors.textGrey, fontSize: 14),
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
              Navigator.pop(ctx);

              final creditProvider = Provider.of<CreditProvider>(context, listen: false);
              final identityProvider = Provider.of<IdentityProvider>(context, listen: false);
              final noteProvider = Provider.of<SecureNoteProvider>(context, listen: false);
              final favoriteProvider = Provider.of<FavoriteProvider>(context, listen: false);

              if (item.type == FavoriteItemType.credit) {
                creditProvider.toggleFavorite(item.originalIndex!, false);
              } else if (item.type == FavoriteItemType.identity) {
                identityProvider.toggleFavorite(item.originalIndex!, false);
              } else if (item.type == FavoriteItemType.note) {
                noteProvider.toggleFavorite(item.originalItem.id);
              }

              favoriteProvider.removeFavorite(item.id);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Removed from favorites',
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.red,
                  duration: Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text(
              'Remove',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  String _getImagePath(FavoriteItemType type) {
    switch (type) {
      case FavoriteItemType.credit:
        return 'assets/images/card.png';
      case FavoriteItemType.identity:
        return 'assets/images/profile.png';
      case FavoriteItemType.note:
        return 'assets/images/note.png';
    }
  }

  double _getImageSize(FavoriteItemType type) {
    switch (type) {
      case FavoriteItemType.credit:
        return 28;
      case FavoriteItemType.identity:
        return 28;
      case FavoriteItemType.note:
        return 24;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Consumer4<CreditProvider, IdentityProvider,
            SecureNoteProvider, FavoriteProvider>(
          builder: (context, creditProvider, identityProvider,
              noteProvider, favoriteProvider, child) {

            WidgetsBinding.instance.addPostFrameCallback((_) {
              favoriteProvider.loadFavorites(
                creditCards: creditProvider.cards,
                identities: identityProvider.identities,
                notes: noteProvider.notes,
              );
            });

            return Column(
              children: [
                CustomAppBar(
                  title: 'Favorites',
                  onBackPressed: null,
                  rightButtonText: 'Pro',
                  centerTitle: false,
                ),
                CustomDivider(),

                Expanded(
                  child: favoriteProvider.favoriteItems.isEmpty
                      ? const EmptyFavoritesWidget()
                      : ListView.builder(
                    padding: const EdgeInsets.only(top: 35, bottom: 16, left: 16, right: 16),
                    itemCount: favoriteProvider.favoriteItems.length,
                    itemBuilder: (context, index) {
                      final item = favoriteProvider.favoriteItems[index];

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
                          contentPadding: const EdgeInsets.only(
                            left: 12,
                            right: 4,
                            top: 5,
                            bottom: 5,
                          ),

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
                                _getImagePath(item.type),
                                width: _getImageSize(item.type),
                                height: _getImageSize(item.type),
                                color: AppColors.buttonBlue,
                                colorBlendMode: BlendMode.srcIn,
                                errorBuilder: (context, error, stackTrace) {
                                  IconData iconData;
                                  switch (item.type) {
                                    case FavoriteItemType.credit:
                                      iconData = Icons.credit_card;
                                      break;
                                    case FavoriteItemType.identity:
                                      iconData = Icons.person;
                                      break;
                                    case FavoriteItemType.note:
                                      iconData = Icons.note_alt;
                                      break;
                                  }
                                  return Icon(
                                    iconData,
                                    color: AppColors.buttonBlue,
                                    size: 22,
                                  );
                                },
                              ),
                            ),
                          ),

                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: const TextStyle(
                                  color: AppColors.textWhite,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),

                              if (item.websiteLink != null) ...[
                                const SizedBox(height: 0),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.websiteLink!,
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.7),
                                          fontSize: 13,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),

                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  final creditProvider = Provider.of<CreditProvider>(context, listen: false);
                                  final identityProvider = Provider.of<IdentityProvider>(context, listen: false);
                                  final noteProvider = Provider.of<SecureNoteProvider>(context, listen: false);
                                  final favoriteProvider = Provider.of<FavoriteProvider>(context, listen: false);

                                  if (item.type == FavoriteItemType.credit) {
                                    creditProvider.toggleFavorite(item.originalIndex!, false);
                                  } else if (item.type == FavoriteItemType.identity) {
                                    identityProvider.toggleFavorite(item.originalIndex!, false);
                                  } else if (item.type == FavoriteItemType.note) {
                                    noteProvider.toggleFavorite(item.originalItem.id);
                                  }

                                  favoriteProvider.removeFavorite(item.id);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Removed from favorites',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      backgroundColor: Colors.red,
                                      duration: Duration(seconds: 1),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                                child: const Padding(
                                  padding: EdgeInsets.all(0),
                                  child: Icon(
                                    Icons.favorite,
                                    color: Colors.red,
                                    size: 20,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 0),

                              GestureDetector(
                                onTapDown: (TapDownDetails details) async {
                                  final selected = await showMenu(
                                    context: context,
                                    position: RelativeRect.fromLTRB(
                                      details.globalPosition.dx,
                                      details.globalPosition.dy,
                                      0,
                                      0,
                                    ),
                                    color: AppColors.containerBg,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      side: BorderSide(
                                        color: Colors.white.withOpacity(0.1),
                                      ),
                                    ),
                                    elevation: 8,
                                    items: [
                                      const PopupMenuItem(
                                        value: 'remove',
                                        height: 40,
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.delete_outline,
                                              color: Colors.red,
                                              size: 18,
                                            ),
                                            SizedBox(width: 0),
                                            Text(
                                              'Remove',
                                              style: TextStyle(
                                                color: Colors.red,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );

                                  if (selected == 'remove') {
                                    _showRemoveConfirmationDialog(context, item);
                                  }
                                },
                                child: const Padding(
                                  padding: EdgeInsets.only(right: 4),
                                  child: Icon(
                                    Icons.more_vert,
                                    color: Colors.white,
                                    size: 21,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          onTap: () {
                            switch (item.type) {
                              case FavoriteItemType.credit:
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const CreditListScreen(),
                                  ),
                                );
                                break;
                              case FavoriteItemType.identity:
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const IdentityListScreen(),
                                  ),
                                );
                                break;
                              case FavoriteItemType.note:
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const NoteListScreen(),
                                  ),
                                );
                                break;
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),

                CustomBottomNavBar(
                  onItemSelected: _onBottomItemTapped,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}