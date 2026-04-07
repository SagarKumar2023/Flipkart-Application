import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
class ElectronicPage extends StatefulWidget {
  const ElectronicPage({super.key});

  @override
  State<ElectronicPage> createState() => _ElectronicPageState();
}

class _ElectronicPageState extends State<ElectronicPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: TextWidget(
          text: "Electroni Page",
          fontSize: 12,
          fontWeight: FontWeight.w700,
          textColor: ColorUtils.black,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
