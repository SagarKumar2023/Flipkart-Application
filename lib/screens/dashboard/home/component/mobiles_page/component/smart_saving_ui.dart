import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class SmartSavingUi extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback onTap;
  const SmartSavingUi({super.key, required this.title, required this.image, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        alignment: AlignmentGeometry.topCenter,
        children: [
          bounce.Bounce(
            onPressed:onTap,
            duration: Duration(milliseconds: 100),
            child: Container(
                margin: EdgeInsets.only(top: 20),
                padding: EdgeInsets.only(top: 30,left: 0.5,right: 0.5,bottom: 5),
                // decoration: BoxDecoration(
                //     borderRadius: BorderRadius.all(Radius.circular(10)),
                //     gradient: ColorUtils.appBarGradientOne
                // ),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(10),
                  ),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF36D4F4),
                      Color(0xFF9DE9FF),
                    ],
                  ),
                ),
                child:  Column(
                  children: [
                    Text(
                      textAlign: TextAlign.center,
                      title,style: GoogleFonts.changaOne(
                      fontSize: 9,
                      //height: 2,
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.w400,
                    ),),
                    VerticalSpace(height: 5),
                    Align(
                      alignment: AlignmentGeometry.bottomRight,
                      child: Container(
                        margin: EdgeInsets.only(right: 2),
                        padding: EdgeInsets.only(left: 8,right: 8,top: 0,bottom: 0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(30)),
                          color: Colors.blueAccent,
                        ),
                        child: Icon(Icons.arrow_right_alt,color: ColorUtils.white,size: 15,),
                      ),
                    )
                  ],
                )
            ),
          ),
          Container(
            height: 50,width: 50,
            decoration: BoxDecoration(
              image: DecorationImage(
                image:AssetImage(image),
                fit: BoxFit.fill,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
