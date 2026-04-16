import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class PremiumPickUi extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String title;
  final String subTitle;

  const PremiumPickUi({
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
        child: Stack(
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.all(Radius.circular(15))
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(15)),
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
            Container(
              height: 180,
              padding: const EdgeInsets.only(left: 3,right: 3,top: 10,bottom: 10),
              decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.24),
                  borderRadius: const BorderRadius.all(Radius.circular(15))
              ),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(
                      text: title.toUpperCase(),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      textColor: ColorUtils.white,
                      textAlign: TextAlign.center,
                    ),
                    Spacer(),
                    TextWidget(
                      text: subTitle,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      textColor: ColorUtils.white,
                      textAlign: TextAlign.center,
                      height: 1,
                    ),
                  ],
                ),
              ),
            )
          ],
        )
      ),
    );
  }
}