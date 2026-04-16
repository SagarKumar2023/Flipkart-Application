import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class TheLaunchPartyUi extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String title;
  final String subTitle;

  const TheLaunchPartyUi({
    super.key,
    required this.onTap,
    required this.image,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      child:bounce.Bounce(
        onPressed:onTap,
        duration: Duration(milliseconds: 100),
        child: Container(
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Color(0xffD31730),
          ),
          child: Column(
            children: [
              Container(
                height: 130,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(12),
                    topLeft: Radius.circular(12),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(12),
                    topLeft: Radius.circular(12),
                  ),
                  child: Image.network(
                    image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                ),
              ),
              Divider(color: Color(0xffF2AA42),height: 1,),
              Padding(
                padding: const EdgeInsets.only(left: 3,right: 3,top: 6,bottom: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TextWidget(
                      text: title,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      textColor: ColorUtils.white,
                      textAlign: TextAlign.center,
                      maxLine: 1,
                    ),
                    TextWidget(
                      text: subTitle,
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                      textColor: ColorUtils.white,
                      textAlign: TextAlign.center,
                      height: 1,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}