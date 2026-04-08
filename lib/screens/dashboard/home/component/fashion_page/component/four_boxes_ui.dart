import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class PriceWiseItemWidget extends StatelessWidget {
  final PriceWiseProductModel item;

  const PriceWiseItemWidget({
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
            height: 180,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: NetworkImage(item.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: 40,
                      left: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _threeDText("UNDER"),
                        _threeDText(item.price),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 2,
                    ),
                    decoration: const BoxDecoration(
                      borderRadius:
                      BorderRadius.all(Radius.circular(50)),
                      color: ColorUtils.white,
                    ),
                    child: const Icon(
                      Icons.arrow_forward_rounded,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          TextWidget(
            text: item.discount,
            fontSize: 14,
            fontWeight: FontWeight.w800,
            textColor: ColorUtils.black,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _threeDText(String text) {
    return Stack(
      children: [
        // Deep shadow layer
        Positioned(
          left: 2,
          top: 2,
          child: TextWidget(
            text: text,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            textColor: Colors.black.withOpacity(0.7),
            height: 1,
          ),
        ),

        // Main text
        Text(
          text,
          style: TextStyle(
            fontSize: 20,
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


  // Widget _threeDText(String text) {
  //   return Stack(
  //     children: [
  //       Positioned(
  //         left: 2,
  //         top: 2,
  //         child: TextWidget(
  //           text: text,
  //           fontSize: 20,
  //           fontWeight: FontWeight.bold,
  //           textColor: Colors.black54,
  //           height: 1,
  //         ),
  //       ),
  //       TextWidget(
  //         text: text,
  //         fontSize: 20,
  //         fontWeight: FontWeight.bold,
  //         textColor: Colors.white,
  //         height: 1,
  //       ),
  //     ],
  //   );
  // }
}

class PriceWiseProductModel {
  final String imageUrl;
  final String price;
  final String discount;

  PriceWiseProductModel({
    required this.imageUrl,
    required this.price,
    required this.discount,
  });
}