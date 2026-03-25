import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/AppColors.dart';
import '../widgets/pro_button.dart';
import '../widgets/app_search_bar.dart';
import 'add_login_screen.dart';
import '../widgets/app_data.dart';

class AppLoginsScreen extends StatefulWidget {
  const AppLoginsScreen({super.key});

  @override
  State<AppLoginsScreen> createState() => _AppLoginsScreenState();
}

class _AppLoginsScreenState extends State<AppLoginsScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<AppData> _filteredApps = kAvailableApps;

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredApps = kAvailableApps;
      } else {
        _filteredApps = kAvailableApps
            .where((app) =>
            app.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).padding.bottom + 80;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.white,
                      size: 20,
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const ProButton(),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Reusable Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: AppSearchBar(
                controller: _searchController,
                onChanged: _onSearchChanged,
                hint: 'Search apps...',
              ),
            ),

            const SizedBox(height: 16),

            // App List
            Expanded(
              child: _filteredApps.isEmpty
                  ? Center(
                child: Text(
                  'No apps found',
                  style: TextStyle(
                    color: AppColors.white.withOpacity(0.4),
                    fontSize: 14,
                  ),
                ),
              )
                  : ListView.separated(
                padding: EdgeInsets.fromLTRB(20, 0, 20, bottomPadding),
                itemCount: _filteredApps.length,
                separatorBuilder: (_, __) => Divider(
                  color: AppColors.white.withOpacity(0.07),
                  height: 1,
                ),
                itemBuilder: (context, index) {
                  final app = _filteredApps[index];
                  return _AppListTile(
                    app: app,
                    onTap: () =>
                        Get.to(() => AddLoginScreen(app: app)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppListTile extends StatelessWidget {
  final AppData app;
  final VoidCallback onTap;

  const _AppListTile({required this.app, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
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
                  app.iconPath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Center(
                    child: Text(
                      app.name[0],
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

            // App name & URL
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    app.name,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    app.url,
                    style: TextStyle(
                      color: AppColors.white.withOpacity(0.4),
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // Chevron
            Icon(
              Icons.chevron_right,
              color: AppColors.white.withOpacity(0.3),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}