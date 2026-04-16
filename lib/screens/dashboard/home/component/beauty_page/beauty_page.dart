import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/best_quality_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/dermat_approved_skincare_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/discount_for_you_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/explore_our_stores_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/glam_on_a_budget_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/going_viral_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/lowest_price_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/premium_pick_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/the_launch_party_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/tob_10_beauty_static_data.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/top_10_beauty_buy_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/trending_brand_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/voucher_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/list_boxes_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/mobiles_page/component/mobiles_page_static_data.dart';
import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/category_item_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/component/common_banner_indicator.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flipkar_project/utils/spacing_utils.dart';

class BeautyPage extends StatefulWidget {
  const BeautyPage({super.key});

  @override
  State<BeautyPage> createState() => _BeautyPageState();
}

class _BeautyPageState extends State<BeautyPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Banner
        CommonBannerWithIndicator(
          autoPlayInterval: 2,
          autoPlayAnimationDuration: 800,
          imageList: Tob10BeautyStaticData.bannerList,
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
                children: Tob10BeautyStaticData.categoryListOne.map((item) {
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
                children: Tob10BeautyStaticData.categoryListTwo.map((item) {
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
          imageList: Tob10BeautyStaticData.bankDiscountList,
          onTap: (image, index) {
            debugPrint("Tapped: $index");
          },
        ),
        VerticalSpace(height: 30),
        /// Top 10 beauty buys
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Top 10 beauty buys",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 5),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: Tob10BeautyStaticData.top10BeautyBuyList.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Top10BeautyBuyUi(
                    onTap: () {},
                    image: item.imageUrl,
                    title: item.title,
                    subTitle: item.subTitle,
                    itemCount: "${index + 1}.",
                  ),
                );
              },
            ).toList(),
          ),
        ),
        /// Trending brands
        VerticalSpace(height: 15),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Trending brands",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 5),
        Center(
          child: Wrap(
            spacing: 10,
            runSpacing: 12,
            children: Tob10BeautyStaticData.trendingBrandList.map((item) {
              return TrendingBrandUi(item: item);
            }).toList(),
          ),
        ),
        /// The Launch Party
        VerticalSpace(height: 15),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          margin: EdgeInsets.only(left: 10,right: 10),
          width: screenWidth(context),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: ColorUtils.launchPartyGradient
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: TextWidget(
                  text: "The Launch Party",
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  textColor: ColorUtils.white,
                ),
              ),
              const VerticalSpace(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: Tob10BeautyStaticData.launchPartyList.map((item) => Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: TheLaunchPartyUi(
                        onTap: () {},
                        image: item.imageUrl,
                        title: item.title,
                        subTitle: item.subTitle,
                      ),
                    ),
                  )
                      .toList(),
                ),
              )
            ],
          ),
        ),
        /// Premium picks
        VerticalSpace(height: 15),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Premium picks",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 5),
        Center(
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: Tob10BeautyStaticData.premiumPickList.map((item) {
              return SizedBox(
                width: MediaQuery.of(context).size.width / 3 - 14,
                child: PremiumPickUi(
                  onTap: () {},
                  image: item.imageUrl,
                  title: item.title,
                  subTitle: item.subTitle,
                ),
              );
            }).toList(),
          ),
        ),
        /// Glam on a budget
        VerticalSpace(height: 15),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Glam on a budget",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 5),
        Center(
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: Tob10BeautyStaticData.glamOnABudgetList.map((item) {
              return SizedBox(
                width: MediaQuery.of(context).size.width / 3 - 14,
                child: GlamOnABudgetUi(
                  onTap: () {},
                  title: item.title,
                  subTitle: item.subTitle,
                  discountOff: item.discountOff,
                ),
              );
            }).toList(),
          ),
        ),
        /// Dermat-approved skincare
        VerticalSpace(height: 15),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Dermat-approved skincare",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 5),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: Tob10BeautyStaticData.dermatApprovedSkincareList.map((item) => Padding(
              padding: const EdgeInsets.only(right: 10),
              child: DermatApprovedSkincareUi(
                onTap: () {},
                image: item.imageUrl,
                title: item.title,
                subTitle: item.subTitle,
              ),
            ),
            ).toList(),
          ),
        ),
        VerticalSpace(height: 10),
        /// Explore Our Stores
        VerticalSpace(height: 15),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TextWidget(
            text: "Explore Our Stores",
            fontSize:22,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.black,
            textAlign: TextAlign.start,
          ),
        ),
        VerticalSpace(height: 5),
        Center(
          child: Wrap(
            spacing: 10,
            runSpacing: 12,
            children: Tob10BeautyStaticData.exploreOurStoresList.map((item) {
              return ExploreOurStoresUi(
                onTap: () {},
                image: item.image,
              //  title: item.title,
              );
            }).toList(),
          ),
        ),
        /// Lowest prices:Only on LIVE
        VerticalSpace(height: 10),
        LowestPriceUi(),
        VerticalSpace(height: 10),
        /// The offer that's going viral
        GoingViralUi(),
        /// voucher
        VerticalSpace(height: 10),
        VoucherUi(),
        VerticalSpace(height: 10),
        /// Discount for you
        DiscountForYouUi(),
        /// Best quality
        VerticalSpace(height: 10),
        BestQualityUi(),
        VerticalSpace(height: 10),
        /// Top Rated
        Center(
          child: Wrap(
            spacing: 10,
            runSpacing: 12,
            children: Tob10BeautyStaticData.listBoxesList.map((item) {
              return ListBoxesUi(item: item);
            }).toList(),
          ),
        ),
      ],
    );
  }
}
