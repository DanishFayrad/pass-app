import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/AppColors.dart';
import '../controllers/login_controller.dart';
import '../screens/editloginscreen.dart';
import 'login_item.dart';


class LoginItemTile extends StatelessWidget {
  final LoginItem item;

  const LoginItemTile({super.key, required this.item});

  void _showOptionsMenu(BuildContext context, LoginController controller) {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay =
    Overlay.of(context).context.findRenderObject() as RenderBox;
    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(button.size.bottomRight(Offset.zero),
            ancestor: overlay),
        button.localToGlobal(button.size.bottomRight(Offset.zero),
            ancestor: overlay),
      ),
      Offset.zero & overlay.size,
    );

    showMenu(
      context: context,
      position: position,
      color: const Color(0xFF1E1E2E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      items: [
        PopupMenuItem(
          value: 'edit',
          child: Row(
            children: const [
              Icon(Icons.edit_outlined, color: Colors.white, size: 16),
              SizedBox(width: 10),
              Text('Edit',
                  style: TextStyle(color: Colors.white, fontSize: 14)),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: const [
              Icon(Icons.delete_outline, color: Colors.redAccent, size: 16),
              SizedBox(width: 10),
              Text('Delete',
                  style:
                  TextStyle(color: Colors.redAccent, fontSize: 14)),
            ],
          ),
        ),
      ],
    ).then((value) {
      if (value == 'edit') {
        Get.to(() => EditLoginScreen(item: item));
      } else if (value == 'delete') {
        _confirmDelete(context, controller);
      }
    });
  }

  void _confirmDelete(BuildContext context, LoginController controller) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E2E),
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Delete Item',
          style:
          TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Are you sure you want to delete ${item.appName}?',
          style: TextStyle(
              color: Colors.white.withOpacity(0.6), fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.white.withOpacity(0.5)),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              controller.deleteItem(item.id);
            },
            child: const Text(
              'Delete',
              style: TextStyle(
                  color: Colors.redAccent, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.find<LoginController>();

    return Row(
      children: [
        // App Icon
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              item.appIconPath,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Center(
                child: Text(
                  item.appName[0],
                  style: const TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 14),

        // App name & username
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.appName,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.username,
                style: TextStyle(
                  color: AppColors.white.withOpacity(0.4),
                  fontSize: 12,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),

        // ❤️ Favourite — RED when active
        GestureDetector(
          onTap: () => controller.toggleFavourite(item.id),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Icon(
              item.isFavourite ? Icons.favorite : Icons.favorite_border,
              color: item.isFavourite
                  ? Colors.redAccent
                  : AppColors.white.withOpacity(0.3),
              size: 20,
            ),
          ),
        ),

        // 3 dots menu
        Builder(
          builder: (btnContext) => GestureDetector(
            onTap: () => _showOptionsMenu(btnContext, controller),
            child: Padding(
              padding: const EdgeInsets.only(left: 2),
              child: Icon(
                Icons.more_vert,
                color: AppColors.white.withOpacity(0.4),
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );
  }
}