import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class FlipkartLoginScreen extends StatefulWidget {
  const FlipkartLoginScreen({super.key});

  @override
  State<FlipkartLoginScreen> createState() => _FlipkartLoginScreenState();
}

class _FlipkartLoginScreenState extends State<FlipkartLoginScreen> {
  final TextEditingController emailController = TextEditingController();
  bool showLanguageMenu = false;

  final List<String> languages = [
    "English",
    "हिंदी",
    "मराठी",
    "తెలుగు",
    "മലയാളം",
    "ગુજરાતી",
    "ଓଡ଼ିଆ",
    "ਪੰਜਾਬੀ",
    "தமிழ்",
    "বাংলা",
    "ಕನ್ನಡ",
    "Kiswahili",
    "اردو",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Main background content
          Column(
            children: [
              _buildTopHeader(),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(22, 22, 22, 280),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                         TextWidget(
                          text: "Log in for the best experience",
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          textColor: ColorUtils.black,
                        ),
                        const SizedBox(height: 22),
                        const TextWidget(
                          text: "Enter your Email ID to continue",
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          textColor: ColorUtils.greyText,
                        ),
                        const SizedBox(height: 20),
                        _buildEmailField(),
                        const SizedBox(height: 26),
                        Align(
                          alignment: Alignment.centerRight,
                          child: GestureDetector(
                            onTap: () {},
                            child: const TextWidget(
                              text: "Use Phone Number",
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              textColor: ColorUtils.primaryColor,
                            ),
                          ),
                        ),
                        const SizedBox(height: 34),
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              height: 1.6,
                              color: ColorUtils.greyText,
                              fontWeight: FontWeight.w400,
                            ),
                            children: const [
                              TextSpan(
                                text:
                                "By continuing, you confirm that you are above 18 years of age, and you agree to the Flipkart's ",
                              ),
                              TextSpan(
                                text: "Terms of Use",
                                style: TextStyle(
                                  color: ColorUtils.primaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(text: " and "),
                              TextSpan(
                                text: "Privacy Policy",
                                style: TextStyle(
                                  color: ColorUtils.primaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          /// dark overlay when language popup open
          if (showLanguageMenu)
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    showLanguageMenu = false;
                  });
                },
                child: Container(
                  color: ColorUtils.overlayColor.withOpacity(0.35),
                ),
              ),
            ),

          /// language popup
          if (showLanguageMenu) _buildLanguagePopup(),

          /// bottom card
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildBottomLoginCard(),
          ),
        ],
      ),
    );
  }

  Widget _buildTopHeader() {
    return Container(
      height: 178,
      width: double.infinity,
      color: ColorUtils.primaryColor,
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned(
              left: 14,
              top: 14,
              child: InkWell(
                onTap: () {},
                child: const Icon(
                  Icons.close,
                  size: 34,
                  color: ColorUtils.white,
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.flutter_dash,
                      color: ColorUtils.secondaryColor,
                      size: 30,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "Flipkart",
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xffD8D8D8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    return Container(
      height: 76,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: ColorUtils.borderColor,
          width: 2,
        ),
        color: ColorUtils.white,
      ),
      child: Stack(
        children: [
          Positioned(
            left: 14,
            top: -1,
            child: Container(
              color: ColorUtils.backgroundColor,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: const TextWidget(
                text: "Email ID",
                fontSize: 12,
                fontWeight: FontWeight.w500,
                textColor: ColorUtils.greyText,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 14),
            child: TextField(
              controller: emailController,
              cursorColor: ColorUtils.black,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "",
                hintStyle: GoogleFonts.inter(),
              ),
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: ColorUtils.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomLoginCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: const BoxDecoration(
        color: ColorUtils.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        boxShadow: [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 14,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  height: 56,
                  width: 56,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xffFFE400),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.flutter_dash,
                      color: ColorUtils.primaryColor,
                      size: 34,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidget(
                        text: "Login to Flipkart",
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        textColor: ColorUtils.black,
                      ),
                      SizedBox(height: 4),
                      TextWidget(
                        text: "Sagar Kumar",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        textColor: ColorUtils.greyText,
                      ),
                      SizedBox(height: 2),
                      TextWidget(
                        text: "7295992604",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        textColor: ColorUtils.greyText,
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      showLanguageMenu = !showLanguageMenu;
                    });
                  },
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xffCFCFCF)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.language, size: 20, color: ColorUtils.black),
                        SizedBox(width: 6),
                        TextWidget(
                          text: "EN",
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          textColor: ColorUtils.black,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 58,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorUtils.primaryColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const TextWidget(
                  text: "PROCEED",
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.3,
                  textColor: ColorUtils.white,
                ),
              ),
            ),
            const SizedBox(height: 18),
            GestureDetector(
              onTap: () {},
              child: const TextWidget(
                text: "USE ANOTHER MOBILE NUMBER",
                fontSize: 15,
                fontWeight: FontWeight.w500,
                textColor: ColorUtils.greyText,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 18),
            Container(
              height: 1,
              width: double.infinity,
              color: const Color(0xffE7E7E7),
            ),
            const SizedBox(height: 14),
            RichText(
              textAlign: TextAlign.start,
              text: TextSpan(
                style: GoogleFonts.inter(
                  fontSize: 12,
                  height: 1.6,
                  color: const Color(0xff8F8F95),
                  fontWeight: FontWeight.w400,
                ),
                children: const [
                  TextSpan(
                    text:
                    "By continuing you accept to share your Truecaller ",
                  ),
                  TextSpan(
                    text: "profile information",
                    style: TextStyle(
                      color: ColorUtils.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: " with Flipkart, and agree to the ",
                  ),
                  TextSpan(
                    text: "privacy policy",
                    style: TextStyle(
                      color: ColorUtils.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: " and ",
                  ),
                  TextSpan(
                    text: "terms of service",
                    style: TextStyle(
                      color: ColorUtils.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: " of Flipkart.",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguagePopup() {
    return Positioned(
      top: 64,
      right: 16,
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 160,
          height: 520,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: ColorUtils.white,
            borderRadius: BorderRadius.circular(4),
            boxShadow: const [
              BoxShadow(
                color: Color(0x22000000),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: languages.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  setState(() {
                    showLanguageMenu = false;
                  });
                },
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: TextWidget(
                    text: languages[index],
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    textColor: ColorUtils.black,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}