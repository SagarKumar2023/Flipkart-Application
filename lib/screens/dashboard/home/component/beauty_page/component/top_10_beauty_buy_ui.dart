import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class Top10BeautyBuyUi extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String title;
  final String subTitle;
  final String itemCount;


  const Top10BeautyBuyUi({
    super.key,
    required this.onTap,
    required this.image,
    required this.title,
    required this.subTitle, required this.itemCount,
  });

  @override
  Widget build(BuildContext context) {
    return bounce.Bounce(
      duration: Duration(milliseconds: 100),
      onPressed:onTap,
      child: Container(
        height: 200,
        width:140,
        margin: EdgeInsets.all(5),
        decoration: BoxDecoration(
          gradient: ColorUtils.top10BeautyBoxGradient,
          borderRadius: const BorderRadius.all(Radius.circular(20))
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8,top: 2),
                  child: TextWidget(
                    text: itemCount,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    textColor: ColorUtils.white,
                  ),
                ),
                VerticalSpace(height: 2),
                Center(
                  child: Container(
                    height: 90,
                    width: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 8,
                          spreadRadius: 1,
                          offset: const Offset(0, 4),
                          color: Colors.black.withOpacity(0.18),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(100),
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
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(left: 7,right: 7,bottom: 7),
                  child: Column(
                    children: [
                      Center(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Transform.translate(
                              offset: const Offset(1.5, 1.5),
                              child: Text(
                                title,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.libreBaskerville(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black.withOpacity(0.7),
                                ),
                              ),
                            ),
                            Text(
                              title,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.libreBaskerville(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    offset: Offset(0, 1),
                                    blurRadius: 3,
                                    color: Colors.black45,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Center(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Transform.translate(
                              offset: const Offset(1.5, 1.5),
                              child: Text(
                                subTitle,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.libreBaskerville(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black.withOpacity(0.7),
                                ),
                              ),
                            ),
                            Text(
                              subTitle,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.libreBaskerville(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    offset: Offset(0, 1),
                                    blurRadius: 3,
                                    color: Colors.black45,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              ],
            )
          ],
        )
      ),
    );
  }
}