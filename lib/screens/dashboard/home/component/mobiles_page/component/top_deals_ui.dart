import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class TopDealsUi extends StatelessWidget {
  final TopDealsProductModel item;

  const TopDealsUi({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (screenWidth(context) / 2) - 20,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: ColorUtils.normalOrange
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  height: 130,
                  margin:  EdgeInsets.only(left: 20,right: 20,top: 20),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(item.imageUrl),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Container(
                  color: ColorUtils.secondaryColor,
                  width: screenWidth(context),
                  child:  TextWidget(
                    text: item.productTitle,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    textColor: ColorUtils.black,
                    textAlign: TextAlign.center,
                    height: 1.5,
                  ),
                ),
                VerticalSpace(height:8),
                _threeDText("From ${item.price}"),
                VerticalSpace(height:10),

              ],
            ),
          ),

        ],
      ),
    );
  }

  Widget _threeDText(String text) {
    return Stack(
      children: [
        Positioned(
          left: 2,
          top: 2,
          child: TextWidget(
            text: text,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            textColor: Colors.black.withOpacity(0.7),
            height: 1,
          ),
        ),
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            height: 1,
            shadows: [
              Shadow(
                offset: Offset(0, 1),
                blurRadius: 4,
                color: Colors.black.withOpacity(0.8),
              ),
              Shadow(
                offset: Offset(1, 1),
                blurRadius: 6,
                color: Colors.black.withOpacity(0.6),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class TopDealsProductModel {
  final String imageUrl;
  final String price;
  final String productTitle;

  TopDealsProductModel({
    required this.imageUrl,
    required this.price,
    required this.productTitle,
  });
}