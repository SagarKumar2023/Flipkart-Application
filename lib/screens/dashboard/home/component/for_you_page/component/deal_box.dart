import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class DealBox extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String title;
  final String subTitle;
  const DealBox({super.key, required this.onTap, required this.image, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: bounce.Bounce(
        onPressed:onTap,
        duration: Duration(milliseconds: 100),
        child: Container(
          margin: EdgeInsets.all(5),
          child: Column(
            children: [
              Container(
                height: 92,
                decoration:  BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  image: DecorationImage(image:AssetImage(image),fit: BoxFit.contain),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xffD8FFFE),
                      Color(0xffAEE4FF),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 5),
              TextWidget(
                text: title,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                textColor: ColorUtils.black,
                textAlign: TextAlign.center,
                height: 1.5,
              ),
              TextWidget(
                text: subTitle,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                textColor: ColorUtils.grey,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}



class DealBoxTwo extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String title;
  final String subTitle;

  const DealBoxTwo({
    super.key,
    required this.onTap,
    required this.image,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          bounce.Bounce(
            onPressed:onTap,
            duration: Duration(milliseconds: 100),
            child: Container(
              margin: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: ColorUtils.primaryColor,
              ),
              child: Column(
                children: [
                  Container(
                    height: 92,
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
                  const SizedBox(height: 3),
                  TextWidget(
                    text: title,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    textColor: ColorUtils.white,
                    textAlign: TextAlign.center,
                    maxLine: 1,
                  ),
                  const SizedBox(height: 3),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: TextWidget(
              text: subTitle,
              fontSize: 11,
              fontWeight: FontWeight.w500,
              textColor: ColorUtils.greyText,
              textAlign: TextAlign.center,
              maxLine: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class SummerEssentialBox extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String title;
  final String subTitle;

  const SummerEssentialBox({
    super.key,
    required this.onTap,
    required this.image,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      width: 120,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          bounce.Bounce(
            onPressed:onTap,
            duration: Duration(milliseconds: 100),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xffFDC31C).withOpacity(0.8),
              ),
              child: Column(
                children: [
                  Container(
                    height: 118,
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
                  const SizedBox(height: 3),
                  TextWidget(
                    text: title,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    textColor: ColorUtils.black,
                    textAlign: TextAlign.center,
                    maxLine: 1,
                  ),
                  const SizedBox(height: 3),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: TextWidget(
              text: subTitle,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              textColor: ColorUtils.greyText,
              textAlign: TextAlign.center,
              maxLine: 1,
            ),
          ),
        ],
      ),
    );
  }
}