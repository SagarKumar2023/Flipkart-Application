import 'package:carousel_slider/carousel_slider.dart';
import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flutter/material.dart';

class CommonBannerWithIndicator extends StatefulWidget {
  final List<String> imageList;
  final double height;
  final double borderRadius;
  final int autoPlayInterval;
  final int autoPlayAnimationDuration;
  final Function(String image, int index)? onTap;

  const CommonBannerWithIndicator({
    super.key,
    required this.imageList,
    this.height = 160,
    this.borderRadius = 18,
    this.onTap,
    required this.autoPlayInterval,
    required this.autoPlayAnimationDuration,
  });

  @override
  State<CommonBannerWithIndicator> createState() => _CommonBannerWithIndicatorState();
}

class _CommonBannerWithIndicatorState extends State<CommonBannerWithIndicator> {
  int currentBanner = 0;
  final CarouselSliderController _carouselController =
  CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    if (widget.imageList.isEmpty) {
      return Column(
        children: [
          SizedBox(
            height: widget.height,
            width: double.infinity,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                child: _errorPlaceholder(),
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        CarouselSlider.builder(
          carouselController: _carouselController,
          itemCount: widget.imageList.length,
          itemBuilder: (context, index, realIndex) {
            return GestureDetector(
              onTap: () {
                widget.onTap?.call(widget.imageList[index], index);
              },
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  color: Colors.white,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        widget.imageList[index],
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return _gradientPlaceholder();
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return _errorPlaceholder();
                        },
                      ),
                      /// dark overlay
                      Container(
                        decoration: BoxDecoration(
                          borderRadius:
                          BorderRadius.circular(widget.borderRadius),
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
          options: CarouselOptions(
            height: widget.height,
            viewportFraction: 0.92,
            enlargeCenterPage: false,
            autoPlay: true,
            autoPlayInterval:  Duration(seconds:widget.autoPlayInterval),
            autoPlayAnimationDuration:  Duration(milliseconds: widget.autoPlayAnimationDuration),
            autoPlayCurve: Curves.easeInOut,
            enableInfiniteScroll: widget.imageList.length > 1,
            onPageChanged: (index, reason) {
              setState(() {
                currentBanner = index;
              });
            },
          ),
        ),

        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.imageList.length, (index) => GestureDetector(
              onTap: () {
                _carouselController.animateToPage(index);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                height: 6,
                width: currentBanner == index ? 20 : 6,
                decoration: BoxDecoration(
                  color: currentBanner == index ? ColorUtils.primaryColor : ColorUtils.iconGrey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _gradientPlaceholder() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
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
    );
  }

  Widget _errorPlaceholder() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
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
        child: Text(
          "Image not available",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}