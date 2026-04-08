import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class DealInnerFourBox extends StatelessWidget {
  final Color? bgColor;
  final String heading;
  final Gradient? boxGradient;

  final String box1Image;
  final String box1Title;
  final String box1SubTitle;
  final VoidCallback box1OnTap;

  final String box2Image;
  final String box2Title;
  final String box2SubTitle;
  final VoidCallback box2OnTap;

  final String box3Image;
  final String box3Title;
  final String box3SubTitle;
  final VoidCallback box3OnTap;

  final String box4Image;
  final String box4Title;
  final String box4SubTitle;
  final VoidCallback box4OnTap;

  const DealInnerFourBox({
    super.key,
    required this.box1Image,
    required this.box1Title,
    required this.box1SubTitle,
    required this.box1OnTap,
    required this.box2Image,
    required this.box2Title,
    required this.box2SubTitle,
    required this.box2OnTap,
    required this.box3Image,
    required this.box3Title,
    required this.box3SubTitle,
    required this.box3OnTap,
    required this.box4Image,
    required this.box4Title,
    required this.box4SubTitle,
    required this.box4OnTap, required this.heading, this.bgColor, this.boxGradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      width: screenWidth(context),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: bgColor ?? null,
          gradient: boxGradient??null
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           TextWidget(
            text: heading,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
          ),
          const VerticalSpace(height: 10),

          Container(
            padding: const EdgeInsets.all(10),
            width: screenWidth(context),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: ColorUtils.white,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildBox(
                        image: box1Image,
                        title: box1Title,
                        subTitle: box1SubTitle,
                        onTap: box1OnTap,
                      ),
                    ),
                    const HorizontalSpace(width: 10),
                    Expanded(
                      child: _buildBox(
                        image: box2Image,
                        title: box2Title,
                        subTitle: box2SubTitle,
                        onTap: box2OnTap,
                      ),
                    ),
                  ],
                ),

                const VerticalSpace(height: 15),

                Row(
                  children: [
                    Expanded(
                      child: _buildBox(
                        image: box3Image,
                        title: box3Title,
                        subTitle: box3SubTitle,
                        onTap: box3OnTap,
                      ),
                    ),
                    const HorizontalSpace(width: 10),
                    Expanded(
                      child: _buildBox(
                        image: box4Image,
                        title: box4Title,
                        subTitle: box4SubTitle,
                        onTap: box4OnTap,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBox({
    required String image,
    required String title,
    required String subTitle,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        bounce.Bounce(
          onPressed:onTap,
          duration: Duration(milliseconds: 100),
          child: Container(
            height: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: ColorUtils.grey,
              image: DecorationImage(
                image: NetworkImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextWidget(
          text: title,
          fontSize: 13,
          fontWeight: FontWeight.w500,
          textColor: ColorUtils.grey,
        ),
        TextWidget(
          text: subTitle,
          fontSize: 14,
          fontWeight: FontWeight.w700,
          textColor: ColorUtils.black,
        ),
      ],
    );
  }
}