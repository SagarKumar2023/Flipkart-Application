import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/component/deal_inner_four_box.dart';
import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flutter/material.dart';
class BestQualityUi extends StatelessWidget {
  const BestQualityUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: DealInnerFourBox(
        bgColor: ColorUtils.pink,
        heading: "Best Hair Care",

        box1Image:
        "https://i.pinimg.com/736x/f0/16/dc/f016dc32f2548584a67de70853daba23.jpg",
        box1Title: "Hair Serum",
        box1SubTitle: "Top Deal",
        box1OnTap: () {},

        box2Image:"https://i.pinimg.com/736x/d1/af/ee/d1afee8d6f53d0b9fda9736f777656a0.jpg",
        box2Title: "Hair Shampoo",
        box2SubTitle: "Top Pick",
        box2OnTap: () {},

        box3Image:
        "https://i.pinimg.com/736x/85/85/83/858583c032f17651e08a0fd5567e77ba.jpg",
        box3Title: "Hair Oil",
        box3SubTitle: "Best Seller",
        box3OnTap: () {},

        box4Image:
        "https://i.pinimg.com/736x/a2/c0/d7/a2c0d72f8c4893ddc2d33700e375b3c7.jpg",
        box4Title: "Hair Mask",
        box4SubTitle: "Top Rated",
        box4OnTap: () {},
      ),
    );
  }
}
