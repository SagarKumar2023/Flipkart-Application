import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/fashion_page_static_data.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/list_boxes_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/component/deal_inner_four_box.dart';
import 'package:flipkar_project/screens/dashboard/home/component/mobiles_page/component/mobiles_page_static_data.dart';
import 'package:flipkar_project/screens/dashboard/home/component/mobiles_page/component/smart_saving_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/mobiles_page/component/top_deals_ui.dart';
import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/icons_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/category_item_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/component/common_banner_indicator.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;
class DiscountForYouUi extends StatelessWidget {
  const DiscountForYouUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: DealInnerFourBox(
        bgColor: ColorUtils.pink,
        heading: "Discount for you",

        box1Image:
        "https://i.pinimg.com/1200x/f3/05/21/f305216d6d99fda726b21f079eae72ce.jpg",
        box1Title: "Hair Serum",
        box1SubTitle: "Top Deal",
        box1OnTap: () {},

        box2Image:"https://i.pinimg.com/1200x/17/63/0c/17630c1896547f1a7183f06ac8d7214e.jpg",
        box2Title: "Hair Shampoo",
        box2SubTitle: "Top Pick",
        box2OnTap: () {},

        box3Image:
        "https://i.pinimg.com/736x/0b/37/2d/0b372dd58d41ebed133dbfe29a42c323.jpg",
        box3Title: "Hair Oil",
        box3SubTitle: "Best Seller",
        box3OnTap: () {},

        box4Image:
        "https://i.pinimg.com/736x/53/61/b4/5361b42161025141296bdde70925746e.jpg",
        box4Title: "Hair Mask",
        box4SubTitle: "Top Rated",
        box4OnTap: () {},
      ),
    );
  }
}