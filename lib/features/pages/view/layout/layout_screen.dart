import 'package:flutter/material.dart';
import 'package:stock_project/features/pages/view/home/home_screen.dart';

import '../../../../core/utils/app_colors.dart';
import '../predict/predict_screen.dart';
import '../profile/profile_screen.dart';

class LayOutScreen extends StatefulWidget {
  final int currentIndex;

  const LayOutScreen({super.key, this.currentIndex = 0});

  @override
  State<LayOutScreen> createState() => _LayOutScreenState();
}

class _LayOutScreenState extends State<LayOutScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
    StockPredictionScreen(),
     ProfileScreen(),
  ];

  void changeTab(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  void initState() {
    selectedIndex = widget.currentIndex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
          _buildItem(Icons.home, 'Explore', 0),
          _buildItem(Icons.bar_chart, 'Result', 1),
          _buildItem(Icons.person, 'Profile', 2),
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
