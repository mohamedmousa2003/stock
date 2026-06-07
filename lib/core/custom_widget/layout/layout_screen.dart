import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../config/cache/shared_preferences/purchase_history_storage.dart';
import '../../../features/chat/presentation/views/smart_coach_view.dart';
import '../../../features/favourite/pages/view/favourites_screen.dart';
import '../../../features/home/pages/view/home_screen.dart';
import '../../../features/payment/models/stock_purchase.dart';
import '../../../features/predict/page/view/predict_screen.dart';
import '../../../features/profile/presentation/pages/profile/profile_screen.dart';
import '../../utils/app_string.dart';

class LayOutScreen extends StatefulWidget {
  final int currentIndex;

  const LayOutScreen({super.key, this.currentIndex = 0});

  @override
  State<LayOutScreen> createState() => _LayOutScreenState();
}

class _LayOutScreenState extends State<LayOutScreen> {
  int selectedIndex = 0;

  List<StockPurchase> purchases = [];

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.currentIndex;

    _loadPurchases();
  }

  Future<void> _loadPurchases() async {
    final data = await PurchaseHistoryStorage.loadPurchasesNewestFirst();

    if (!mounted) return;

    setState(() {
      purchases = data;
    });
  }

  void changeTab(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const HomeScreen(),
      const StockPredictionScreen(),
      SmartCoachChatView(),

      // PurchasedStocksScreen(
      //   purchases: List<StockPurchase>.unmodifiable(purchases),
      // ),
      const FavouritesScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: screens[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        backgroundColor: AppColors.white,
        type: BottomNavigationBarType.shifting,
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: AppColors.gray,
        elevation: 10,
        onTap: changeTab,
        items: [
          _buildItem(Icons.home, AppStrings.home, 0),
          _buildItem(Icons.bar_chart, AppStrings.predict, 1),
          _buildItem(Icons.history_edu_outlined, AppStrings.history, 2),
          _buildItem(Icons.favorite_border, AppStrings.favourite, 3),
          _buildItem(Icons.person, AppStrings.profile, 4),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildItem(IconData icon, String label, int index) {
    return BottomNavigationBarItem(
      icon: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: selectedIndex == index
              ? AppColors.selectedBlue
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.primaryColor, size: 30),
      ),
      label: label,
    );
  }
}
