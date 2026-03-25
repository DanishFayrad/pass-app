import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/AppColors.dart';
import '../controllers/login_controller.dart';

import '../widgets/pro_button.dart';
import '../widgets/login_item_tile.dart';
import '../widgets/app_search_bar.dart';
import '../widgets/login_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final LoginController loginController = Get.find<LoginController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              /// Top Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Password manager",
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ProButton(),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// Search Bar — reusable widget
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppSearchBar(
                  controller: _searchController,
                  onChanged: (query) =>
                      setState(() => _searchQuery = query),
                ),
              ),

              /// Hero Image — hidden while searching
              if (_searchQuery.isEmpty)
                Image.asset(
                  "assets/images/hero.png",
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),

              const SizedBox(height: 4),

              /// All Items Heading
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "All Items",
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// Items List or Empty State
              Obx(() {
                final List<LoginItem> filtered = _searchQuery.isEmpty
                    ? loginController.loginItems
                    : loginController.loginItems
                    .where((item) =>
                item.appName
                    .toLowerCase()
                    .contains(_searchQuery.toLowerCase()) ||
                    item.username
                        .toLowerCase()
                        .contains(_searchQuery.toLowerCase()))
                    .toList();

                // No items saved at all
                if (loginController.loginItems.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: Center(
                      child: Column(
                        children: [
                          Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              color: const Color(0xff0f172a),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.list,
                              color: AppColors.inactiveDot,
                              size: 40,
                            ),
                          ),
                          const SizedBox(height: 15),
                          const Text(
                            "All your items will be displayed here",
                            style: TextStyle(color: AppColors.subtitle),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                // Items exist but search found nothing
                if (filtered.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Center(
                      child: Text(
                        'No results for "$_searchQuery"',
                        style: TextStyle(
                          color: AppColors.white.withOpacity(0.4),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => Divider(
                    color: AppColors.white.withOpacity(0.07),
                    height: 1,
                  ),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: LoginItemTile(item: filtered[index]),
                    );
                  },
                );
              }),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}