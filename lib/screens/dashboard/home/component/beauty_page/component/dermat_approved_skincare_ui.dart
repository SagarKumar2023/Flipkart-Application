import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class DermatApprovedSkincareUi extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String title;
  final String subTitle;

  const DermatApprovedSkincareUi({
    super.key,
    required this.onTap,
    required this.image,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 135,

      child:bounce.Bounce(
          onPressed:onTap,
          duration: Duration(milliseconds: 100),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(5),
                width: screenWidth(context),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                 gradient: ColorUtils.dermatApprovedGradient,
                  // image: DecorationImage(
                  //   image: AssetImage("assets/product_image/beauty_trending_brands/cerave.png"),
                  //   fit: BoxFit.contain,
                  // ),
                ),
                child: Column(
                  children: [
                    VerticalSpace(height: 15),
                    Container(
                        height: 100,
                        width: screenWidth(context),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13),
                         //gradient: ColorUtils.dermatApprovedGradient,
                          image: DecorationImage(
                            image: AssetImage(image),
                            fit: BoxFit.contain,
                          ),
                        ),
                    ) ,
                    VerticalSpace(height: 10),
                    TextWidget(
                      text: title,
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                      textColor: ColorUtils.white,
                      textAlign: TextAlign.center,
                    ),

                    VerticalSpace(height: 3),
                    TextWidget(
                      text: subTitle,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      textColor: ColorUtils.white,
                      textAlign: TextAlign.center,
                      height: 1,
                    ),
                    VerticalSpace(height: 3),
                  ],
                ),
              ),
            ],
          )
      ),
    );
  }
}