import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/tob_10_beauty_static_data.dart';
import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class LowestPriceUi extends StatelessWidget {
  const LowestPriceUi({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color(0xffE7E2FF),
      ),
      child: Column(
        children: [
          VerticalSpace(height: 5),
          TextWidget(
            text: "Lowest prices: Only on LIVE",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
          VerticalSpace(height: 5),
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color(0xffFFFFFF),
            ),
            child: Row(
              children: [
                SizedBox(
                  height: 230,
                  width: 130,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius:  BorderRadius.circular(12),
                        child: Image.network(
                          height: 230,
                          width: 130,
                          "https://i.pinimg.com/736x/cd/ed/c1/cdedc1a76548f430b0fdf5cbd5fc485a.jpg",
                          fit: BoxFit.fill,
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(
                              child: Icon(
                                Icons.image_not_supported,
                                color: Colors.grey,
                              ),
                            );
                          },
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 7,left: 30),
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.only(left: 10,right: 3,top: 3,bottom: 3),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(topLeft: Radius.circular(50),bottomLeft: Radius.circular(50)),
                                    color: Color(0xffC80A23),
                                  ),
                                  child: Center(
                                    child: TextWidget(
                                      text: "Replay",
                                      fontSize:11,
                                      fontWeight: FontWeight.w700,
                                      textColor: ColorUtils.white,
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.only(left: 5,right: 10,top: 3,bottom: 3),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(topRight: Radius.circular(50),bottomRight: Radius.circular(50)),
                                    color: ColorUtils.black,
                                  ),
                                  child: Center(
                                    child: TextWidget(
                                      text: "22.1 L",
                                      fontSize:11,
                                      fontWeight: FontWeight.w700,
                                      textColor: ColorUtils.white,
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: screenWidth(context),
                            padding: EdgeInsets.all(7),
                            margin: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.black.withOpacity(0.5),
                            ),
                            child:  Center(
                              child: TextWidget(
                                text: "Watch Now",
                                fontSize:14,
                                fontWeight: FontWeight.w600,
                                textColor: ColorUtils.white,
                                textAlign: TextAlign.start,
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: 10,right: 6),
                    decoration: BoxDecoration(),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(
                          text: "From ₹89",
                          fontSize:13,
                          fontWeight: FontWeight.w800,
                          textColor: ColorUtils.black,
                          textAlign: TextAlign.start,
                        ),
                        TextWidget(
                          text: "Daily Glow Routine",
                          fontSize:11,
                          fontWeight: FontWeight.w300,
                          textColor: ColorUtils.black,
                          textAlign: TextAlign.start,
                        ),
                        VerticalSpace(height: 4),
                        Container(
                          padding: EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7),
                            color: Colors.black.withOpacity(0.5),
                          ),
                          child:  Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(Icons.timer,color: ColorUtils.white,size: 14,),
                              HorizontalSpace(width: 5),
                              TextWidget(
                                text: "5h:01m:56s",
                                fontSize:11,
                                fontWeight: FontWeight.w600,
                                textColor: ColorUtils.white,
                                textAlign: TextAlign.start,
                              ),

                            ],
                          ),
                        ),
                        VerticalSpace(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: List.generate(
                            Tob10BeautyStaticData.imageList.length > 4 ? 4 : Tob10BeautyStaticData.imageList.length, (index) {
                              final isLastVisible = index == 3 && Tob10BeautyStaticData.imageList.length > 4;
                              return SizedBox(
                                width: 73,
                                height: 73,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.network(
                                        Tob10BeautyStaticData.imageList[index],
                                        width: 73,
                                        height: 73,
                                        fit: BoxFit.fill,
                                        errorBuilder: (context, error, stackTrace) {
                                          return const Center(
                                            child: Icon(
                                              Icons.image_not_supported,
                                              color: Colors.grey,
                                            ),
                                          );
                                        },
                                      ),
                                    ),

                                    // 4th item par overlay
                                    if (isLastVisible)
                                      Container(
                                        width: 73,
                                        height: 73,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          color: Colors.black.withOpacity(0.45),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "+${Tob10BeautyStaticData.imageList.length - 4}",
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              );
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}