import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/fashion_page_static_data.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/list_boxes_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/mobiles_page/component/mobiles_page_static_data.dart';
import 'package:flipkar_project/screens/dashboard/home/component/mobiles_page/component/smart_saving_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/mobiles_page/component/top_deals_ui.dart';
import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/icons_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/category_item_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/component/common_banner_indicator.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;
class GoingViralUi extends StatelessWidget {
  const GoingViralUi({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.only(top: 15,bottom: 15),
      margin: EdgeInsets.only(left: 10,right: 10,bottom: 21),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        color: ColorUtils.pink,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20,bottom: 10),
            child: TextWidget(
              text: "The offer that's going viral",
              fontSize:20,
              fontWeight: FontWeight.w700,
              textColor: ColorUtils.black,
              textAlign: TextAlign.start,
            ),
          ),
          SizedBox(
            height: 330,
            child: ListView.builder(
              padding: EdgeInsets.only(left: 20,right: 20),
              scrollDirection: Axis.horizontal,
              itemCount: MobilesPageStaticData.weddingCollectionList.length,
              itemBuilder: (context, index) {
                return  Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Container(
                    height: 350,
                    width: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        image: NetworkImage("https://i.pinimg.com/736x/b1/e4/e5/b1e4e5e623867c25f0afd1fb1ddd507e.jpg"),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Container(
                      height: 350,
                      width: 200,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.black.withOpacity(0.36)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.remove_red_eye_outlined,color: ColorUtils.white,),
                              HorizontalSpace(width: 5),
                              TextWidget(
                                text: "1.8Cr",
                                fontSize:16,
                                fontWeight: FontWeight.bold,
                                textColor: ColorUtils.white,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          Spacer(),

                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.only(left: 14,right: 14,top: 7,bottom: 7),
                                decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.36),
                                    borderRadius: BorderRadius.all(Radius.circular(100))
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.production_quantity_limits,color: ColorUtils.white,size: 16,),
                                    HorizontalSpace(width: 5),
                                    TextWidget(
                                      text: "6 Products",
                                      fontSize:14,
                                      fontWeight: FontWeight.bold,
                                      textColor: ColorUtils.white,
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                              HorizontalSpace(width: 10),
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.36),
                                    borderRadius: BorderRadius.all(Radius.circular(100))
                                ),
                                child:Icon(Icons.volume_off_outlined,color: ColorUtils.white,size: 20,),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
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