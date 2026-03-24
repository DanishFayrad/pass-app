import 'package:flutter/material.dart';
import '../../../../utils/colors.dart';
import '../../../../models/favorite_model.dart';

class FavoriteItemWidget extends StatelessWidget {
  final FavoriteItem item;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback? onRemoveWithConfirmation;

  const FavoriteItemWidget({
    super.key,
    required this.item,
    required this.onTap,
    required this.onDelete,
    this.onRemoveWithConfirmation,
  });

  String _getImagePath() {
    switch (item.type) {
      case FavoriteItemType.credit:
        return 'assets/images/card.png';
      case FavoriteItemType.identity:
        return 'assets/images/profile.png';
      case FavoriteItemType.note:
        return 'assets/images/note.png';
    }
  }

  double _getImageSize() {
    switch (item.type) {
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
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.22),
        borderRadius: BorderRadius.circular(14),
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
              _getImagePath(),
              width: _getImageSize(),
              height: _getImageSize(),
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
            IconButton(
              onPressed: onDelete,
              icon: const Icon(
                Icons.favorite,
                color: Colors.red,
                size: 20,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),

            const SizedBox(width: 8),

            IconButton(
              onPressed: () async {
                final result = await showMenu<String>(
                  context: context,
                  position: const RelativeRect.fromLTRB(100, 100, 0, 0),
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
                          SizedBox(width: 8),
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

                if (result == 'remove') {
                  print("Remove selected"); // Debug line
                  if (onRemoveWithConfirmation != null) {
                    onRemoveWithConfirmation!();
                  }
                }
              },
              icon: const Icon(
                Icons.more_vert,
                color: Colors.white,
                size: 21,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),

        onTap: onTap,
      ),
    );
  }
}