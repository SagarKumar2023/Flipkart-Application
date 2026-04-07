import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/icons_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';

/// realtime update mujhe nhi mil rha hai
class TopAppbar extends StatefulWidget {
  final int selectedTopCategory;
  final ValueChanged<int> onCategorySelected;

  const TopAppbar({
    super.key,
    required this.selectedTopCategory,
    required this.onCategorySelected,
  });

  @override
  State<TopAppbar> createState() => _TopAppbarState();
}

class _TopAppbarState extends State<TopAppbar> {
  final List<Map<String, dynamic>> categories = [
    {"title": "For You", "icon": Icons.shopping_bag_outlined},
    {"title": "Fashion", "icon": Icons.checkroom_outlined},
    {"title": "Mobiles", "icon": Icons.smartphone_outlined},
    {"title": "Beauty", "icon": Icons.brush_outlined},
    {"title": "Electroni...", "icon": Icons.tv_outlined},
    {"title": "Home", "icon": Icons.chair_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 40, 10, 0),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xff57ACFF),
            Color(0xffFCFDFF),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(
                      color: Color(0xffFFE500),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x12000000),
                          blurRadius: 4,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image(image: AssetImage(IconsUtils.fLogo),height: 25,),
                        const VerticalSpace(height: 2),
                        const TextWidget(
                          text: "Flipkart",
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          textColor: ColorUtils.black,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
              ),
              HorizontalSpace(width: 8),
              Expanded(
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(
                      color: Color(0xffF5F5F5),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x12000000),
                          blurRadius: 4,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 20,
                          width: 20,
                          decoration: BoxDecoration(
                            color: const Color(0xffC2185B),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Center(
                            child: TextWidget(
                              text: "5",
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              textColor: ColorUtils.white,
                            ),
                          ),
                        ),
                        const VerticalSpace(height: 5),
                        const TextWidget(
                          text: "Minutes",
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          textColor: ColorUtils.black,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
              ),
              HorizontalSpace(width: 8),
              Expanded(
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color:Color(0xffF5F5F5),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x12000000),
                          blurRadius: 4,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image(image: AssetImage(IconsUtils.airplane),height: 25,),
                        const VerticalSpace(height: 2),
                        const TextWidget(
                          text: "Travel",
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          textColor: ColorUtils.black,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
              ),
              HorizontalSpace(width: 8),
              Expanded(
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Color(0xffF5F5F5),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x12000000),
                          blurRadius: 4,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image(image: AssetImage(IconsUtils.grocery),height: 25,),
                        const VerticalSpace(height: 2),
                         TextWidget(
                          text: "Grocery",
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                           textColor: ColorUtils.black,
                          textAlign: TextAlign.center,
                          // height: 0.85,
                        ),
                      ],
                    ),
                  )
              ),
            ],
          ),

          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              color: ColorUtils.white.withOpacity(0.55),
              borderRadius: BorderRadius.circular(10),
            ),
            child:  Row(
              children: [
                Icon(Icons.location_on, size: 16, color: ColorUtils.iconGrey),
                SizedBox(width: 6),
                TextWidget(
                  text: "201318",
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  textColor: ColorUtils.black,
                ),
                SizedBox(width: 8),
                TextWidget(
                  text: "Add address",
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  textColor: ColorUtils.black,
                  textDecoration: TextDecoration.underline,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: ColorUtils.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: ColorUtils.borderColor,
                      width: 1.5,
                    ),
                  ),
                  child: TextField(
                    cursorColor: ColorUtils.primaryColor,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: ColorUtils.black,
                    ),
                    decoration: InputDecoration(
                      hintText: "shoes",
                      hintStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: ColorUtils.grey,
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: ColorUtils.iconGrey,
                        size: 24,
                      ),
                      suffixIcon: const Icon(
                        Icons.camera_alt_outlined,
                        color: ColorUtils.iconGrey,
                        size: 22,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.only(top: 7),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: ColorUtils.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.center_focus_strong,
                    color: ColorUtils.iconGrey, size: 22),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 72,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 18),
              itemBuilder: (context, index) {
                final item = categories[index];
                final isSelected = widget.selectedTopCategory == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      widget.onCategorySelected(index);
                    });
                  },
                  child: Column(
                    children: [
                      Container(
                        height: 34,
                        width: 34,
                        decoration: isSelected? BoxDecoration(
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10)),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xffC9E7FF),
                              Color(0xffF7FBFE),
                            ],
                          ),
                        ):null,
                        child: Icon(
                          item["icon"] as IconData,
                          size: 22,
                          color: ColorUtils.iconGrey,
                        ),
                      ),
                      const SizedBox(height: 3),
                      TextWidget(
                        text: item["title"] as String,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        textColor: ColorUtils.black,
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 3,
                        width: 40,
                        decoration: BoxDecoration(
                          color: isSelected ? ColorUtils.primaryColor : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}