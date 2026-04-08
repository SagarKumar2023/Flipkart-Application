import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;


class ListBoxesUi extends StatelessWidget {
  final ListBoxesUiModel item;

  const ListBoxesUi({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (screenWidth(context) / 2) - 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          bounce.Bounce(
            onPressed:(){},
            duration: Duration(milliseconds: 100),
            child: Container(
              height: 230,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13),
                image: DecorationImage(
                  image: NetworkImage(item.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(
                          Radius.circular(8),
                        ),
                        color: ColorUtils.white,
                      ),
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: item.ratingCount,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: ColorUtils.black,
                              ),
                            ),
                            TextSpan(
                              text: "★",
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Colors.green,
                              ),
                            ),
                            TextSpan(
                              text: " (${item.ratingTotal})",
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: ColorUtils.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            width: 160,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: item.productName,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: ColorUtils.black,
                    ),
                  ),
                  TextSpan(
                    text: " ${item.productTitle}",
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: ColorUtils.greyText,
                    ),
                  ),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(
            width: 160,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: item.beforePrice,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: ColorUtils.greyText,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: ColorUtils.greyText,
                    ),
                  ),
                  TextSpan(
                    text: "  ₹${item.afterPrice}",
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: ColorUtils.black,
                    ),
                  ),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

        ],
      ),
    );
  }
}

class ListBoxesUiModel {
  final String imageUrl;
  final String beforePrice;
  final String afterPrice;
  final String productName;
  final String productTitle;
  final String ratingCount;
  final String ratingTotal;

  ListBoxesUiModel({
    required this.imageUrl,
    required this.beforePrice,
    required this.afterPrice,
    required this.productName,
    required this.productTitle,
    required this.ratingCount,
    required this.ratingTotal,
  });
}