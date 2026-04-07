import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/image_utils.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class ForYouPage extends StatefulWidget {
  const ForYouPage({super.key});

  @override
  State<ForYouPage> createState() => _ForYouPageState();
}

class _ForYouPageState extends State<ForYouPage> {
  final PageController _pageController = PageController(viewportFraction: 1);
  int currentBanner = 0;

  final List<String> bannerList = [
    "https://images.unsplash.com/photo-1483985988355-763728e1935b?w=1200&q=80",
    "https://images.unsplash.com/photo-1523381210434-271e8be1f52b?w=1200&q=80",
    "https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=1200&q=80",
    "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=1200&q=80",
    "https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?w=1200&q=80",
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _openBanner(String imageUrl, int index) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (_) => BannerDetailsPage(
    //       imageUrl: imageUrl,
    //       title: "Banner ${index + 1}",
    //     ),
    //   ),
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const VerticalSpace(height: 12),
        /// Banner Slider
        bannerWidget(),
        const VerticalSpace(height: 12),
        /// Indicator
        bannerIndicatorWidget(),
        const VerticalSpace(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
            children:[
              HorizontalSpace(width: 5),
              Expanded(
                child: Container(
                  margin: EdgeInsets.all(5),
                  child: Column(
                    children: [
                      Container(
                        height: 92,
                        decoration:  BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          image: DecorationImage(image:AssetImage(ImageUtils.menCloth),fit: BoxFit.contain),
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
                      const SizedBox(height: 8),
                      TextWidget(
                        text: "Min. 70% Off",
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        textColor: ColorUtils.black,
                        textAlign: TextAlign.center,
                        height: 1.5,
                      ),
                      TextWidget(
                        text: "trendy shirts",
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        textColor: ColorUtils.grey,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              //VerticalSpace(height: 8),
              Expanded(
                child: Container(
                  margin: EdgeInsets.all(5),
                  child: Column(
                    children: [
                      Container(
                        height: 92,
                        decoration:  BoxDecoration(
                          image: DecorationImage(image:AssetImage(ImageUtils.girlCloth),fit: BoxFit.contain),
                          borderRadius: BorderRadius.circular(14),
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
                      const SizedBox(height: 8),
                      TextWidget(
                        text: "Shop Now",
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        textColor: ColorUtils.black,
                        textAlign: TextAlign.center,
                        height: 1.5,
                      ),
                      TextWidget(
                        text: "Roll On",
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        textColor: ColorUtils.grey,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
             // VerticalSpace(height: 8),
              Expanded(
                child: Container(
                  margin: EdgeInsets.all(5),
                  child: Column(
                    children: [
                      Container(
                        height: 92,
                        decoration:  BoxDecoration(
                          image: DecorationImage(image:AssetImage(ImageUtils.travelBag),fit: BoxFit.contain),
                          borderRadius: BorderRadius.circular(14),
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
                      const SizedBox(height: 8),
                      TextWidget(
                        text: "Min. 70% Off",
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        textColor: ColorUtils.black,
                        textAlign: TextAlign.center,
                        height: 1.5,
                      ),
                      TextWidget(
                        text: "Bag & Strong",
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        textColor: ColorUtils.grey,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              HorizontalSpace(width: 5),
            ]
        ),
        const VerticalSpace(height: 16),

      ],
    );
  }
  Widget bannerWidget(){
    return  SizedBox(
      height: 160,
      width: screenWidth(context),
      child: PageView.builder(
        controller: _pageController,
        itemCount: bannerList.length,
        onPageChanged: (value) {
          setState(() {
            currentBanner = value;
          });
        },
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => _openBanner(bannerList[index], index),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Colors.white,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      bannerList[index],
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xff1A032A),
                                Color(0xff622C8A),
                                Color(0xff8B5BC5),
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                          ),
                          child: SizedBox(),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xff1A032A),
                                Color(0xff622C8A),
                                Color(0xff8B5BC5),
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                          ),
                          child: const Center(
                            child: TextWidget(
                              text: "Image not available",
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              textColor: Colors.white,
                            ),
                          ),
                        );
                      },
                    ),
                    /// optional dark overlay
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.25),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget bannerIndicatorWidget(){
    return  Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        bannerList.length,
            (index) => GestureDetector(
          onTap: () {
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            height: 6,
            width: currentBanner == index ? 20 : 6,
            decoration: BoxDecoration(
              color: currentBanner == index
                  ? ColorUtils.primaryColor
                  : ColorUtils.iconGrey.withOpacity(0.3),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
      ),
    );
  }


}