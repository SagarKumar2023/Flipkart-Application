import 'package:flipkar_project/screens/dashboard/home/component/beauty_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/electronic_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/for_you_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/home_ui_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/mobiles_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/topAppbar.dart';
import 'package:flutter/material.dart';
import 'package:flipkar_project/utils/color_utils.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// class _HomePageState extends State<HomePage> {
//
//   int selectedTopCategory = 0;
//
//   final List<Widget> pages = const [
//     ForYouPage(),
//     FashionPage(),
//     MobilesPage(),
//     BeautyPage(),
//     ElectronicPage(),
//     HomeUiPage(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       backgroundColor: ColorUtils.backgroundColor,
//       body: CustomScrollView(
//         slivers: [
//           /// SLIVER APP BAR
//           SliverAppBar(
//             expandedHeight: 253,
//             floating: false,
//             pinned: true,
//             backgroundColor: ColorUtils.black.withOpacity(0.2),
//             elevation: 0,
//             toolbarHeight: 2,
//             flexibleSpace: FlexibleSpaceBar(
//               background: Container(
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Color(0xffBFE6FF),
//                       Color(0xffD6F0FF),
//                       Color(0xffEAF7FF),
//                     ],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                 ),
//                 child: TopAppbar(
//                   selectedTopCategory: selectedTopCategory,
//                   onCategorySelected: (index) {
//                     setState(() {
//                       selectedTopCategory = index;
//                     });
//                   },
//                 ),
//               ),
//             ),
//           ),
//           /// BODY
//           SliverToBoxAdapter(
//             child: pages[selectedTopCategory],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _HomePageState extends State<HomePage> {
//   int selectedTopCategory = 0;
//
//   final List<Widget> pages = const [
//     ForYouPage(),
//     FashionPage(),
//     MobilesPage(),
//     BeautyPage(),
//     ElectronicPage(),
//     HomeUiPage(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: ColorUtils.backgroundColor,
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar(
//             expandedHeight: 120,
//             pinned: false,
//             floating: false,
//             automaticallyImplyLeading: false,
//             backgroundColor: const Color(0xffBFE6FF),
//             elevation: 0,
//             flexibleSpace: FlexibleSpaceBar(
//               background: Container(
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Color(0xffBFE6FF),
//                       Color(0xffD6F0FF),
//                       Color(0xffEAF7FF),
//                     ],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                 ),
//                 child: const SafeArea(
//                   bottom: false,
//                   child: TopHeaderContent(),
//                 ),
//               ),
//             ),
//           ),
//
//           /// SEARCH + TABBAR pinned rahenge
//           SliverPersistentHeader(
//             pinned: true,
//             delegate: PinnedHeaderDelegate(
//               minHeight: 165,
//               maxHeight: 165,
//               child: Container(
//                 //color: Colors.red,
//                 color: const Color(0xffEAF7FF),
//                 padding: const EdgeInsets.fromLTRB(10, 5, 10, 8),
//                 child: SafeArea(
//                   top: false,
//                   child: TopPinnedSection(
//                     selectedTopCategory: selectedTopCategory,
//                     onCategorySelected: (index) {
//                       setState(() {
//                         selectedTopCategory = index;
//                       });
//                     },
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           /// BODY
//           SliverToBoxAdapter(
//             child: pages[selectedTopCategory],
//           ),
//         ],
//       ),
//     );
//   }
// }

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
            backgroundColor: const Color(0xffBFE6FF),
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xffBFE6FF),
                      Color(0xffD6F0FF),
                      Color(0xffEAF7FF),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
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
              minHeight: 166,
              maxHeight: 166,
              child: Container(
                color: const Color(0xffEAF7FF),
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

