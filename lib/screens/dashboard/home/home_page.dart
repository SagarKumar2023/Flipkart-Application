import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/beauty_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/electronic_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/fashion_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/for_you_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/home_ui_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/mobiles_page/mobiles_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/topAppbar.dart';
import 'package:flutter/material.dart';
import 'package:flipkar_project/utils/color_utils.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTopCategory = 0;

  final List<Widget> pages = const [
    ForYouPage(),
    FashionPage(),
    MobilesPage(),
    BeautyPage(),
    ElectronicPage(),
    HomeUiPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils.backgroundColor,
      body: CustomScrollView(
        slivers: [
          /// TOP CONTENT scroll hoke invisible ho jayega
          SliverAppBar(
            expandedHeight: 120,
            pinned: false,
            floating: false,
            automaticallyImplyLeading: false,
            backgroundColor: const Color(0xffBEDFFE),
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration:  BoxDecoration(
                  gradient: ColorUtils.appBarGradientOne
                ),
                child: const SafeArea(
                  bottom: false,
                  child: TopHeaderContent(),
                ),
              ),
            ),
          ),
          /// SEARCH + TABBAR pinned rahenge
          SliverPersistentHeader(
            pinned: true,
            delegate: PinnedHeaderDelegate(
              minHeight: 175,
              maxHeight: 175,
              child: Container(
                //color: const Color(0xffEAF7FF),
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 6),
                child: TopPinnedSection(
                  selectedTopCategory: selectedTopCategory,
                  onCategorySelected: (index) {
                    setState(() {
                      selectedTopCategory = index;
                    });
                  },
                ),
              ),
            ),
          ),

          /// BODY
          SliverToBoxAdapter(
            child: pages[selectedTopCategory],
          ),
        ],
      ),
    );
  }
}