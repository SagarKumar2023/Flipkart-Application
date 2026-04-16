import 'package:flutter/material.dart';

class ColorUtils {
  ColorUtils._();

  static const Color primaryColor = Color(0xff1565D8);
  static const Color secondaryColor = Color(0xffFDC100);
  static const Color backgroundColor = Color(0xffF3F4F8);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color greyText = Color(0xff6E6E73);
  static const Color lightGrey = Color(0xffD9D9D9);
  static const Color borderColor = Color(0xff8BC7FF);
  static const Color fieldBgColor = Color(0xffD6EBFF);

  static const Color overlayColor = Color(0xff000000);
  static const Color iconGrey = Color(0xff616161);
  static const Color grey = Color(0xff7A7A7A);
  static const Color softGreen = Color(0xffD7F2E9);
  static const Color normalOrange = Color(0xffFCEEB9);
  static const Color pink = Color(0xffE1C4EA);
  static const Color softPink = Color(0xffE7E2FF);
  static const Color normalPink = Color(0xffFDF1FF);





  static const LinearGradient orangeGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xffFDC31C),
      Color(0xffFCEEB9),
    ],
  );

  static const LinearGradient blueSoftGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xffC4E8FE),
      Color(0xffC3E9FE),
    ],
  );

  static const LinearGradient appBarGradientOne = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xff57ACFF),
      Color(0xffF7FCFF),
    ],
  );

  static const LinearGradient appBarGradientTwo = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xff57ACFF),
      Color(0xffBEDFFE),
    ],
  );

  static const LinearGradient top10BeautyBoxGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xffFCBA70),
      Color(0xffEF3770),
    ],
  );

  static const LinearGradient trendingBrandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomLeft,
    colors: [
      Color(0xffFAAECA),
      Color(0xffFA5863),
    ],
  );

  static const LinearGradient launchPartyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xffEB2C6F),
      Color(0xffFCA795),
    ],
  );

  static const LinearGradient glambudgetGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xffFEDA82),
      Color(0xffFCBF3C),
    ],
  );

  static const LinearGradient dermatApprovedGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xffF9FDFE),
      Color(0xff58B2DE),
    ],
  );
}