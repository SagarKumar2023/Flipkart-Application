import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class VoucherUi extends StatelessWidget {
  const VoucherUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10,right: 10),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: ColorUtils.black.withOpacity(0.3)),
                  color: Color(0xffE4F7F5)
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      "https://i.pinimg.com/736x/33/fd/3a/33fd3a941cf4debf422da8d99c021a0c.jpg",
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.image_not_supported,
                          size: 50,
                          color: Colors.grey,
                        );
                      },
                    ),
                  ),
                  HorizontalSpace(width: 5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(
                          text: "₹1,250 voucher",
                          fontSize:11,
                          fontWeight: FontWeight.w800,
                          textColor: ColorUtils.black,
                          textAlign: TextAlign.start,
                        ),
                        TextWidget(
                          text: "Flipkart Axis Bank",
                          fontSize:10,
                          fontWeight: FontWeight.w300,
                          textColor: ColorUtils.black,
                          textAlign: TextAlign.start,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            TextWidget(
                              text: "Credit Card",
                              fontSize:11,
                              fontWeight: FontWeight.w500,
                              textColor: ColorUtils.black,
                              textAlign: TextAlign.start,
                            ),
                            Icon(Icons.arrow_forward_ios_rounded,color: ColorUtils.black,size: 11,)
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          HorizontalSpace(width: 10),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: ColorUtils.black.withOpacity(0.3)),
                  color: Color(0xffE4F7F5)
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      "https://i.pinimg.com/736x/33/fd/3a/33fd3a941cf4debf422da8d99c021a0c.jpg",
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.image_not_supported,
                          size: 50,
                          color: Colors.grey,
                        );
                      },
                    ),
                  ),
                  HorizontalSpace(width: 5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(
                          text: "₹1,250 voucher",
                          fontSize:11,
                          fontWeight: FontWeight.w800,
                          textColor: ColorUtils.black,
                          textAlign: TextAlign.start,
                        ),
                        TextWidget(
                          text: "Flipkart Axis Bank",
                          fontSize:10,
                          fontWeight: FontWeight.w300,
                          textColor: ColorUtils.black,
                          textAlign: TextAlign.start,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            TextWidget(
                              text: "Credit Card",
                              fontSize:11,
                              fontWeight: FontWeight.w500,
                              textColor: ColorUtils.black,
                              textAlign: TextAlign.start,
                            ),
                            Icon(Icons.arrow_forward_ios_rounded,color: ColorUtils.black,size: 11,)
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
