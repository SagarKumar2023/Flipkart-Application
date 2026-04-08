import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class FeaturedBrandsUi extends StatelessWidget {
  final String title;
  final String subTitle;
  final List<FeaturedBrandItem> items;

  const FeaturedBrandsUi({
    super.key,
    required this.title,
    required this.subTitle,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.libreBaskerville(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.red,
            height: 1,
          ),
        ),
        Text(
          subTitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.libreBaskerville(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: ColorUtils.black,
          ),
        ),
        VerticalSpace(height: 15),
        SizedBox(
          height: 210,
          child: ListView.builder(
            padding: const EdgeInsets.only(left: 10, right: 10),
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  bounce.Bounce(
                    onPressed:(){},
                    duration: Duration(milliseconds: 100),
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      height: 180,
                      width: 145,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        image: DecorationImage(
                          image: NetworkImage(item.bannerImage),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            margin: const EdgeInsets.all(5),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 7,
                            ),
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              color: ColorUtils.white,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.network(
                                    item.logoImage,
                                    height: 18,
                                    width: 18,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                HorizontalSpace(width: 5),
                                Text(
                                  item.title.toUpperCase(),
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.libreBaskerville(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: ColorUtils.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  VerticalSpace(height: 5),
                  TextWidget(
                    text: item.subTitle,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    textColor: ColorUtils.black,
                    textAlign: TextAlign.center,
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class FeaturedBrandItem {
  final String bannerImage;
  final String logoImage;
  final String title;
  final String subTitle;

  FeaturedBrandItem({
    required this.bannerImage,
    required this.logoImage,
    required this.title,
    required this.subTitle,
  });
}