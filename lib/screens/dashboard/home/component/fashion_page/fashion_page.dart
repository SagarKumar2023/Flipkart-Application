import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/category_item_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/fashion_page_static_data.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/featured_brands_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/four_boxes_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/list_boxes_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/component/common_banner_indicator.dart';
import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/component/deal_box.dart';
import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;


class FashionPage extends StatefulWidget {
  const FashionPage({super.key});

  @override
  State<FashionPage> createState() => _FashionPageState();
}

class _FashionPageState extends State<FashionPage> {



  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Banner
        CommonBannerWithIndicator(
          autoPlayInterval: 3,
          autoPlayAnimationDuration: 800,
          imageList: FashionPageStaticData.bannerList,
          onTap: (image, index) {
            debugPrint("Tapped: $index");
          },
        ),

        VerticalSpace(height: 20),


        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.only(left: 10,right: 10),
          child: Column(
            children: [
              Row(
                children: FashionPageStaticData.categoryListOne.map((item) {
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
                children: FashionPageStaticData.categoryListTwo.map((item) {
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

        /// Featured brands Pick you love!
        FeaturedBrandsUi(
          title: "Featured brands",
          subTitle: "Pick you love!",
          items: FashionPageStaticData.featuredBrandList,
        ),

        VerticalSpace(height: 15),

        ///Summer Special offers
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          margin: EdgeInsets.only(left: 10,right: 10),
          width: screenWidth(context),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: ColorUtils.orangeGradient
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: TextWidget(
                  text: "Summer Special offers",
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  textColor: ColorUtils.black,
                ),
              ),
              const VerticalSpace(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    SummerEssentialBox(
                      onTap: () {},
                      image:
                      "https://i.pinimg.com/736x/f6/67/72/f667725d1b372257cb9b29ad30daa398.jpg",
                      title: "From ₹7,829",
                      subTitle: "Best Selling TVs",
                    ),
                    SummerEssentialBox(
                      onTap: () {},
                      image: "https://i.pinimg.com/736x/cd/be/33/cdbe336fc58ad143f8b7d748fc6ce684.jpg",
                      title: "From ₹299",
                      subTitle: "Summer Hair Care",
                    ),
                    SummerEssentialBox(
                      onTap: () {},
                      image: "https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=500",
                      title: "From ₹499",
                      subTitle: "Bedsheets",
                    ),
                    SummerEssentialBox(
                      onTap: () {},
                      image:
                      "https://i.pinimg.com/736x/b4/e8/a8/b4e8a840cc97b6667ceafb0c719101ac.jpg",
                      title: "Min 50% Off",
                      subTitle: "Sunglasses",
                    ),
                    SummerEssentialBox(
                      onTap: () {},
                      image:
                      "https://i.pinimg.com/736x/5a/d9/71/5ad9719a69ed51040354ad5d88cee510.jpg",
                      title: "From ₹399",
                      subTitle: "Slippers",
                    ),
                    SummerEssentialBox(
                      onTap: () {},
                      image:
                      "https://i.pinimg.com/736x/d7/93/a7/d793a7e7151cf7139bbfc859f32be2c1.jpg",
                      title: "From ₹5,999",
                      subTitle: "Air Coolers",
                    ),
                  ],
                ),
              )
            ],
          ),
        ),

        VerticalSpace(height: 15),

        /// New arrivals Exiting deals
        FeaturedBrandsUi(
          title: "New arrivals".toUpperCase(),
          subTitle: "Exiting deals",
          items: FashionPageStaticData.newArrivalsList,
        ),

        VerticalSpace(height: 20),

        ///PRICE-WISE Cool Collections
        Column(
          children: [
            Text(
              "PRICE-WISE",
              style: GoogleFonts.libreBaskerville(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            Text(
              "Cool Collections",
              style: GoogleFonts.libreBaskerville(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 15),

            Wrap(
              spacing: 10,
              runSpacing: 12,
              children: FashionPageStaticData.coolCollectionList.map((item) {
                return PriceWiseItemWidget(item: item);
              }).toList(),
            ),
          ],
        ),

        VerticalSpace(height: 30),

        ///
        SizedBox(
          height: 310,
          child: ListView.builder(
            padding: EdgeInsets.only(left: 10,right: 10),
            scrollDirection: Axis.horizontal,
            itemCount: FashionPageStaticData.weddingCollectionList.length,
            itemBuilder: (context, index) {
              return  bounce.Bounce(
                onPressed:(){},
                duration: Duration(milliseconds: 100),
                child: Container(
                  margin: const EdgeInsets.only(right: 12),
                  height: 290,
                  width: 270,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: DecorationImage(
                      image: NetworkImage(FashionPageStaticData.weddingCollectionList[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        VerticalSpace(height: 30),

        /// List Of Items
        Wrap(
          spacing: 10,
          runSpacing: 12,
          children: FashionPageStaticData.listBoxesList.map((item) {
            return ListBoxesUi(item: item);
          }).toList(),
        ),

        VerticalSpace(height: 30),

        Column(
          children: FashionPageStaticData.verticalList.map((item) {
            return  bounce.Bounce(
              onPressed:(){},
              duration: Duration(milliseconds: 100),
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                height: 120,
                width: screenWidth(context),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: NetworkImage(item.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.black.withOpacity(0.4),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Title 3D Text
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          // Shadow / depth layer
                          Transform.translate(
                            offset: const Offset(2, 2),
                            child: Text(
                              item.title.toUpperCase(),
                              textAlign: TextAlign.center,
                              style: GoogleFonts.libreBaskerville(
                                fontSize: 25,
                                fontWeight: FontWeight.w800,
                                color: Colors.black.withOpacity(0.7),
                              ),
                            ),
                          ),

                          // Main text
                          Text(
                            item.title.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: GoogleFonts.libreBaskerville(
                              fontSize: 25,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  offset: Offset(0, 1),
                                  blurRadius: 4,
                                  color: Colors.black54,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      // Subtitle 3D Text
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Transform.translate(
                            offset: const Offset(1.5, 1.5),
                            child: Text(
                              item.subTitle.toUpperCase(),
                              textAlign: TextAlign.center,
                              style: GoogleFonts.libreBaskerville(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black.withOpacity(0.7),
                              ),
                            ),
                          ),

                          Text(
                            item.subTitle.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: GoogleFonts.libreBaskerville(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  offset: Offset(0, 1),
                                  blurRadius: 3,
                                  color: Colors.black45,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class VerticalBannerModel {
  final String imageUrl;
  final String title;
  final String subTitle;

  VerticalBannerModel({
    required this.imageUrl,
    required this.title,
    required this.subTitle,
  });
}
