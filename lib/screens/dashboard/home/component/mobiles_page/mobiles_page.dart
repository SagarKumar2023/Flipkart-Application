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

class MobilesPage extends StatefulWidget {
  const MobilesPage({super.key});

  @override
  State<MobilesPage> createState() => _MobilesPageState();
}

class _MobilesPageState extends State<MobilesPage> {

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Banner
        CommonBannerWithIndicator(
          autoPlayInterval: 2,
          autoPlayAnimationDuration: 800,
          imageList: MobilesPageStaticData.bannerList,
          onTap: (image, index) {
            debugPrint("Tapped: $index");
          },
        ),
        VerticalSpace(height: 20),

        /// Category
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.only(left: 10,right: 10),
          child: Column(
            children: [
              Row(
                children: MobilesPageStaticData.categoryListOne.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: CategoryItemUi(
                      item: item,
                      onTap: () {},
                    ),
                  );
                }).toList(),
              ),
              VerticalSpace(height: 10),
              Row(
                children: MobilesPageStaticData.categoryListTwo.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: CategoryItemUi(
                      item: item,
                      onTap: () {},
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        VerticalSpace(height: 30),

        /// bank discount banner
        CommonBannerWithIndicator(
          autoPlayInterval: 4,
          autoPlayAnimationDuration: 900,
          height: 80,
          borderRadius: 10,
          imageList: MobilesPageStaticData.bankDiscountList,
          onTap: (image, index) {
            debugPrint("Tapped: $index");
          },
        ),
        VerticalSpace(height: 30),

        /// Upcoming Launches
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Upcoming Launches",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 5),
        CommonBannerWithIndicator(
          autoPlayInterval: 3,
          autoPlayAnimationDuration: 500,
          height: 240,
          imageList: MobilesPageStaticData.upcomingLaunchesList,
          onTap: (image, index) {
            debugPrint("Tapped: $index");
          },
        ),
        VerticalSpace(height: 30),

        /// Top Deals
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Top Deals",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 8),
        Center(
          child: Wrap(
            spacing: 10,
            runSpacing: 12,
            children: MobilesPageStaticData.topDealsList.map((item) {
              return TopDealsUi(item: item);
            }).toList(),
          ),
        ),
        VerticalSpace(height: 30),

        /// Sale of the day
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Sale of the day",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 5),
        CommonBannerWithIndicator(
          autoPlayInterval: 2,
          autoPlayAnimationDuration: 800,
          height:200,
          borderRadius: 10,
          imageList: MobilesPageStaticData.salesOfTheDayList,
          onTap: (image, index) {
            debugPrint("Tapped: $index");
          },
        ),

        /// Mobile ki Paathshaala banner without spacing
        /// best deals for you
        /// summer's new Arrivals
        /// Upcoming Sales
        /// Shop by Price

        /// Sunshine special deals
        VerticalSpace(height: 20),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Sunshine special deals",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 5),
        SizedBox(
          height: 330,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            scrollDirection: Axis.horizontal,
            itemCount: MobilesPageStaticData.sunshineSpecialDealList.length,
            itemBuilder: (context, index) {
              final item = MobilesPageStaticData.sunshineSpecialDealList[index];

              return  bounce.Bounce(
                onPressed:(){},
                duration: Duration(milliseconds: 100),
                child:Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: SizedBox(
                    height: 320,
                    width: 270,
                    child: Stack(
                      children: [
                        Container(
                          height: 350,
                          width: 270,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: ColorUtils.softPink
                          ),
                        ),
                        Container(
                          height: 205,
                          width: 270,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              // color: ColorUtils.grey
                            image: DecorationImage(
                              image: NetworkImage(item.imageUrl),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20,right: 20,bottom: 15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      padding: EdgeInsets.only(top: 0.2,left: 0.2,right: 0.2,bottom: 1.8),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(15),
                                          color: Color(0xFFA599A7)
                                      ),
                                      child: Container(
                                        padding: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(15),
                                            color: ColorUtils.pink
                                        ),
                                        child:  TextWidget(
                                          text: "From ₹${item.price}",
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          textColor: ColorUtils.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  HorizontalSpace(width: 10),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      padding: EdgeInsets.only(top: 0.2,left: 0.2,right: 0.2,bottom: 1.8),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(15),
                                          color: Color(0xFFA599A7)
                                      ),
                                      child: Container(
                                        padding: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(15),
                                            color: ColorUtils.pink
                                        ),
                                        child:  Center(
                                          child: TextWidget(
                                            text: "${item.rating}☆",
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700,
                                            textColor: ColorUtils.black,
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              VerticalSpace(height: 10),
                              TextWidget(
                                text: item.batteryMah,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                textColor: ColorUtils.black,
                              ),
                              VerticalSpace(height: 10),
                              Container(
                                padding: EdgeInsets.only(top: 0.2,left: 0.2,right: 0.2,bottom: 1.8),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Color(0xFFA599A7)
                                ),
                                child: Container(
                                  width: screenWidth(context),
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: ColorUtils.white
                                  ),
                                  child:  TextWidget(
                                    text: item.productName,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    textColor: ColorUtils.black,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        VerticalSpace(height: 30),

        /// watch and Buy now
        VerticalSpace(height: 5),
        Stack(
          alignment: AlignmentGeometry.bottomCenter,
          children: [
            Container(
              padding: EdgeInsets.only(top: 15,bottom: 40),
              margin: EdgeInsets.only(left: 10,right: 10,bottom: 21),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                color: ColorUtils.pink,
              ),
             // height: 410,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20,bottom: 10),
                    child: TextWidget(
                      text: "Watch and buy Now",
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
            ),
            bounce.Bounce(
              onPressed:(){},
              duration: Duration(milliseconds: 100),
              child: Container(
                margin: EdgeInsets.only(left: 40,right: 40,top: 20),
                padding: EdgeInsets.only(top: 0.2,left: 0.2,right: 0.2,bottom: 1.8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: Color(0xFFA599A7),
                ),
                child: Container(
                  width: screenWidth(context),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: ColorUtils.white,
                    border: Border.all(color: ColorUtils.black,width: 1.5)
                  ),
                  child:  TextWidget(
                    text: "explore the whole collection ->".toUpperCase(),
                    fontSize: 12.5,
                    fontWeight: FontWeight.bold,
                    textColor: ColorUtils.black,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ],
        ),

        VerticalSpace(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Smart Savings",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 5),
        /// smart Savings
        Padding(
          padding: const EdgeInsets.only(left: 10,right: 10),
          child: Row(
            children: [
              SmartSavingUi(
                  title: "EXCHANGE",
                  image: IconsUtils.exchangeCard,
                  onTap: (){}
              ),
              HorizontalSpace(width: 6),
              SmartSavingUi(
                  title: "Trust Shield",
                  image: IconsUtils.trustShield,
                  onTap: (){}
              ),
              HorizontalSpace(width: 6),
              SmartSavingUi(
                  title: "Minutes",
                  image: IconsUtils.minutes,
                  onTap: (){}
              ),
              HorizontalSpace(width: 6),
              SmartSavingUi(
                  title: "Cardless EMI",
                  image: IconsUtils.cardLessEmi,
                  onTap: (){}
              ),
              HorizontalSpace(width: 6),
              SmartSavingUi(
                  title: "Flipkart EMI",
                  image: IconsUtils.flipkartEmi,
                  onTap: (){}
              ),            ],
          ),
        ),
        VerticalSpace(height: 30),

        /// summer splash zero emi offers
        /// cool upgrade deals
        /// shop by material
        Container(
          height: 280,
          width: screenWidth(context),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage("https://i.pinimg.com/1200x/2c/0a/f4/2c0af4cc0ac398c956d64cab2d207b39.jpg"),
              fit: BoxFit.fill,
            ),
          ),
        ),
        VerticalSpace(height: 10),

        ///
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Coming soon",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 5),
        bounce.Bounce(
          onPressed:(){

          },
          duration: Duration(milliseconds: 100),
          child: Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            height: 130,
            width: screenWidth(context),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: NetworkImage("https://i.pinimg.com/736x/54/a0/f4/54a0f4d1953682f3567376790402be66.jpg"),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.black.withOpacity(0.2),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: ColorUtils.black.withOpacity(0.5),
                    ),
                    child: Center(
                      child: Icon(Icons.play_arrow,color: ColorUtils.white,),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),

        VerticalSpace(height: 10),
        Center(
          child: Wrap(
            spacing: 10,
            runSpacing: 12,
            children: MobilesPageStaticData.listBoxesList.map((item) {
              return ListBoxesUi(item: item);
            }).toList(),
          ),
        ),
      ],
    );
  }
}