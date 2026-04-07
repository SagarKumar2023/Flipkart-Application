import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
class MobilesPage extends StatefulWidget {
  const MobilesPage({super.key});

  @override
  State<MobilesPage> createState() => _MobilesPageState();
}

class _MobilesPageState extends State<MobilesPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: TextWidget(
          text: "Mobiles Page",
          fontSize: 12,
          fontWeight: FontWeight.w700,
          textColor: ColorUtils.black,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
