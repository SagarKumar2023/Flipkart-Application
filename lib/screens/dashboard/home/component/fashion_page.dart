import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
class FashionPage extends StatefulWidget {
  const FashionPage({super.key});

  @override
  State<FashionPage> createState() => _FashionPageState();
}

class _FashionPageState extends State<FashionPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: TextWidget(
          text: "Fashion Page",
          fontSize: 12,
          fontWeight: FontWeight.w700,
          textColor: ColorUtils.black,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
