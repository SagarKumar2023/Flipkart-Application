import 'package:flipkar_project/screens/dashboard/account/account_page.dart';
import 'package:flipkar_project/screens/dashboard/cart/cart_page.dart';
import 'package:flipkar_project/screens/dashboard/categories/categories_page.dart';
import 'package:flipkar_project/screens/dashboard/home/home_page.dart';
import 'package:flipkar_project/screens/dashboard/play/play_page.dart';
import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int currentBottomIndex = 0;

  final List<Map<String, dynamic>> bottomNavItems = [
    {"icon": Icons.home_filled, "label": "Home"},
    {"icon": Icons.play_circle_outline, "label": "Play"},
    {"icon": Icons.grid_view_outlined, "label": "Categories"},
    {"icon": Icons.person_outline, "label": "Account"},
    {"icon": Icons.shopping_cart_outlined, "label": "Cart"},
  ];

  final List<Widget> pages = const [
    HomePage(),
    PlayPage(),
    CategoriesPage(),
    AccountPage(),
    CartPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils.backgroundColor,
      body: pages[currentBottomIndex],
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(top: 8, bottom: 10),
        decoration: const BoxDecoration(
          color: ColorUtils.white,
          boxShadow: [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              bottomNavItems.length,
                  (index) {
                final selected = currentBottomIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      currentBottomIndex = index;
                    });
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        bottomNavItems[index]["icon"] as IconData,
                        size: 24,
                        color: selected
                            ? ColorUtils.primaryColor
                            : ColorUtils.iconGrey,
                      ),
                      const SizedBox(height: 4),
                      TextWidget(
                        text: bottomNavItems[index]["label"] as String,
                        fontSize: 11,
                        fontWeight:
                        selected ? FontWeight.w700 : FontWeight.w500,
                        textColor: selected
                            ? ColorUtils.primaryColor
                            : ColorUtils.iconGrey,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}