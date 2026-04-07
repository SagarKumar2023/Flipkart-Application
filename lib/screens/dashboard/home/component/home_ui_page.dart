import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
class HomeUiPage extends StatefulWidget {
  const HomeUiPage({super.key});

  @override
  State<HomeUiPage> createState() => _HomeUiPageState();
}

class _HomeUiPageState extends State<HomeUiPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: TextWidget(
          text: "HomeUi Page",
          fontSize: 12,
          fontWeight: FontWeight.w700,
          textColor: ColorUtils.black,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
