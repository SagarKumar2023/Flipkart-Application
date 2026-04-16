import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class GlamOnABudgetUi extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final String subTitle;
  final String? discountOff;


  const GlamOnABudgetUi({
    super.key,
    required this.onTap,
    required this.title,
    required this.subTitle,
    this.discountOff,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      child:bounce.Bounce(
          onPressed:onTap,
          duration: Duration(milliseconds: 100),
          child: Stack(
            children: [
              Container(
                height: 100,
                width: 100,
                padding: const EdgeInsets.only(left: 3,right: 3,top: 10,bottom: 10),
                decoration: BoxDecoration(
                    gradient: ColorUtils.glambudgetGradient,
                    borderRadius: const BorderRadius.all(Radius.circular(15))
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextWidget(
                      text: title,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      textColor: Color(0xff8A5015),
                      textAlign: TextAlign.center,
                    ),
                    TextWidget(
                      text: subTitle,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      textColor: Color(0xff812A20),
                      textAlign: TextAlign.center,
                      height: 1,
                    ),
                    if (discountOff != null && discountOff!.isNotEmpty)
                      TextWidget(
                        text: discountOff!,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        textColor:  Color(0xff8A5015),
                        textAlign: TextAlign.center,
                      ),
                  ],
                ),
              )
            ],
          )
      ),
    );
  }
}