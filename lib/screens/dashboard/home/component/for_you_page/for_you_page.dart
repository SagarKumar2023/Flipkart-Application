import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/component/common_banner_indicator.dart';
import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/component/deal_box.dart';
import 'package:flipkar_project/screens/dashboard/home/component/for_you_page/component/deal_inner_four_box.dart';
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
    "https://i.pinimg.com/1200x/62/cf/43/62cf4360f04589f62c83b22956a35647.jpg",
    "https://i.pinimg.com/736x/ad/89/65/ad89657678c61b0aa45e2e106f8bfda0.jpg",
    "https://i.pinimg.com/1200x/d9/23/4d/d9234d264f44510ec9e45533a07ef7f2.jpg",
    "https://i.pinimg.com/736x/66/23/9d/66239d57550953743b81341f37079388.jpg",
    "https://i.pinimg.com/736x/ec/24/8f/ec248fe695e32b7e90cbea99f5a1af33.jpg",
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const VerticalSpace(height: 12),

        CommonBannerWithIndicator(
          autoPlayInterval: 2,
          autoPlayAnimationDuration: 800,
          imageList: bannerList,
          onTap: (image, index) {
            debugPrint("Tapped: $index");
          },
        ),

        const VerticalSpace(height: 16),
        /// Deal Boxes
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DealBox(
                onTap: (){},
                image: ImageUtils.menCloth,
                title: "Min. 70% Off",
                subTitle: "trendy shirts"
            ),
            DealBox(
                onTap: (){},
                image: ImageUtils.girlCloth,
                title: "Shop Now",
                subTitle: "Roll On"
            ),
            DealBox(
                onTap: (){},
                image: ImageUtils.travelBag,
                title: "Min. 70% Off",
                subTitle: "Bag & Strong"
            ),
          ],
        ),
        const VerticalSpace(height: 8),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Best Deals on Furniture
              DealInnerFourBox(
                boxGradient: ColorUtils.orangeGradient,
                heading: "Best Deals on Furniture",

                box1Image:
                "https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=500",
                box1Title: "Sofa Sets",
                box1SubTitle: "Min. 60% Off",
                box1OnTap: () {},

                box2Image:
                "https://images.unsplash.com/photo-1519947486511-46149fa0a254?w=500",
                box2Title: "Office Chairs",
                box2SubTitle: "From ₹2,499",
                box2OnTap: () {},

                box3Image:
                "https://i.pinimg.com/1200x/a2/ea/86/a2ea869a97d7f4692ac32811f09e968b.jpg",
                box3Title: "Queen Beds",
                box3SubTitle: "Big Savings",
                box3OnTap: () {},

                box4Image:
                "https://i.pinimg.com/736x/c7/b3/0d/c7b30d5262cd6b8a108cb195f81ff11e.jpg",
                box4Title: "Study Tables",
                box4SubTitle: "Top Picks",
                box4OnTap: () {},
              ),


              VerticalSpace(height: 15),

              /// Brand In Spotlight
              TextWidget(
                text: "Brands In Spotlight",
                fontSize: 16,
                fontWeight: FontWeight.w700,
                textColor: ColorUtils.black,
              ),
              VerticalSpace(height: 10),
              Container(
                height: 130,
                margin: EdgeInsets.only(left: 5,right: 5),
                width: screenWidth(context),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: const DecorationImage(
                    image: NetworkImage(
                      "https://i.pinimg.com/1200x/f0/f9/e4/f0f9e45724771f16745ad3f6f640d3ce.jpg",
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              VerticalSpace(height: 15),

              /// Deal BoxesTwo
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DealBoxTwo(
                    onTap: () {},
                    image: "https://i.pinimg.com/736x/ac/0e/62/ac0e62f5c15b425ae6e7872369073455.jpg",
                    title: "Just ₹999",
                    subTitle: "Deal of the day",
                  ),
                  DealBoxTwo(
                    onTap: () {},
                    image: "https://images.unsplash.com/photo-1483985988355-763728e1935b?w=500",
                    title: "Min 60% Off",
                    subTitle: "Women's fashion",
                  ),
                  DealBoxTwo(
                    onTap: () {},
                    image: "https://i.pinimg.com/1200x/6e/73/67/6e7367f4812852083563bf6d4b4b341e.jpg",
                    title: "From ₹799",
                    subTitle: "Travel bags",
                  ),
                ],
              ),
              VerticalSpace(height: 15),

              /// Popular nearby
              DealInnerFourBox(
                bgColor: ColorUtils.softGreen,
                heading: "Popular nearby",
                box1Image: "https://i.pinimg.com/736x/e1/52/be/e152be7bf5b12eda730730748e1e9feb.jpg",
                box1Title: "T-Shirts",
                box1SubTitle: "Sector 18 Stores",
                box1OnTap: () {},

                box2Image:
                "https://i.pinimg.com/736x/07/f3/33/07f3332a569349f71e1223768cfd2ed9.jpg",
                box2Title: "Footwear",
                box2SubTitle: "Near Dadri",
                box2OnTap: () {},

                box3Image:
                "https://i.pinimg.com/736x/7b/91/12/7b9112da9d0b9e6835867579505a212b.jpg",
                box3Title: "Casual Wear",
                box3SubTitle: "Popular nearby",
                box3OnTap: () {},

                box4Image:
                "https://i.pinimg.com/736x/05/12/c3/0512c3e9604238c5983781252198d381.jpg",
                box4Title: "Brands",
                box4SubTitle: "Local offers",
                box4OnTap: () {},
              ),
              VerticalSpace(height: 15),

              /// Summer essentials
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                width: screenWidth(context),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: ColorUtils.orangeGradient
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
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



              TextWidget(
                text: "Flipkart\'s new additions",
                fontSize: 16,
                fontWeight: FontWeight.w700,
                textColor: ColorUtils.black,
              ),
              VerticalSpace(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    SummerEssentialBox(
                      onTap: () {},
                      image:
                      "https://i.pinimg.com/736x/e3/75/58/e37558a8347dd5eaf3818fe95678023d.jpg",
                      title: "From ₹54,999",
                      subTitle: "Latest Laptops",

                    ),
                    SummerEssentialBox(
                      onTap: () {},
                      image:
                      "https://i.pinimg.com/736x/3a/f2/18/3af21871af2af716685cf4141667e0f3.jpg",
                      title: "From ₹1,299",
                      subTitle: "Wireless Earbuds",
                    ),
                    SummerEssentialBox(
                      onTap: () {},
                      image:
                      "https://i.pinimg.com/1200x/bd/01/55/bd0155dc467c1a7b1829ce58845ed303.jpg",
                      title: "From ₹8,999",
                      subTitle: "Smart TVs",
                    ),
                    SummerEssentialBox(
                      onTap: () {},
                      image:
                      "https://i.pinimg.com/736x/71/09/68/710968389609e90b94acbd974953b0b4.jpg",
                      title: "Min 40% Off",
                      subTitle: "New Sneakers",
                    ),
                    SummerEssentialBox(
                      onTap: () {},
                      image:
                      "https://i.pinimg.com/736x/88/5b/9e/885b9e3a7418dd16186cc12fb5bac628.jpg",
                      title: "From ₹799",
                      subTitle: "New Fashion",
                    ),
                    SummerEssentialBox(
                      onTap: () {},
                      image:
                      "https://i.pinimg.com/736x/3b/20/f6/3b20f6ae093a271021bd3808a6a17c51.jpg",
                      title: "From ₹2,499",
                      subTitle: "Home Decor",
                    ),
                  ],
                ),
              ),
              VerticalSpace(height: 15),


              /// Wedding Essentials
              DealInnerFourBox(
                //bgColor: ColorUtils.softPink,
                boxGradient: ColorUtils.orangeGradient,
                heading: "Wedding Essentials",
                box1Image: "https://i.pinimg.com/736x/e5/64/e2/e564e26b9a1be621ebc956abf4801fe1.jpg",
                box1Title: "Lehengas",
                box1SubTitle: "Min. 70% Off",
                box1OnTap: () {},

                box2Image: "https://i.pinimg.com/1200x/b5/93/2e/b5932e67d865608ece183a58d34db3a7.jpg",
                box2Title: "Sherwanis",
                box2SubTitle: "Wedding Deals",
                box2OnTap: () {},

                box3Image: "https://i.pinimg.com/1200x/5f/5f/e4/5f5fe4b1f54e08c6cd97080be4534640.jpg",
                box3Title: "Jewellery",
                box3SubTitle: "Top Picks",
                box3OnTap: () {},

                box4Image: "https://i.pinimg.com/736x/68/6e/41/686e41f08fa6c85915b5e8804c55644a.jpg",
                box4Title: "Heels & Flats",
                box4SubTitle: "From ₹599",
                box4OnTap: () {},
              ),
              VerticalSpace(height: 15),

              /// "Best Gadgets & Appliances
              DealInnerFourBox(
                boxGradient: ColorUtils.orangeGradient,
                heading: "Best Gadgets & Appliances",

                box1Image:
                "https://i.pinimg.com/736x/aa/92/7a/aa927a205c046bba8a57117de99a908e.jpg",
                box1Title: "Smart Watches",
                box1SubTitle: "From ₹1,999",
                box1OnTap: () {},

                box2Image:
                "https://i.pinimg.com/736x/db/c9/b5/dbc9b56e1255e2b806357306deb6f338.jpg",
                box2Title: "Wireless Earbuds",
                box2SubTitle: "Min. 60% Off",
                box2OnTap: () {},

                box3Image:
                "https://i.pinimg.com/736x/52/48/1c/52481ce4ac6872a889c1e78a6abaad19.jpg",
                box3Title: "Gaming Laptops",
                box3SubTitle: "Best Seller",
                box3OnTap: () {},

                box4Image:
                "https://i.pinimg.com/1200x/84/79/69/8479690cf39f1b25b376e3e31c433396.jpg",
                box4Title: "Portable Fans",
                box4SubTitle: "From ₹2,499",
                box4OnTap: () {},
              ),
              VerticalSpace(height: 15),

              /// Fashion's Top Deals
              DealInnerFourBox(
                boxGradient: ColorUtils.orangeGradient,
                heading: "Fashion's Top Deals",

                box1Image: "https://i.pinimg.com/1200x/2e/1c/cd/2e1ccd4d4cc1516e6e404576baf867ae.jpg",
                box1Title: "Men's Wear",
                box1SubTitle: "From ₹799",
                box1OnTap: () {},

                box2Image:
                "https://www.sunnderly.com/cdn/shop/files/CL__JN_3_AA____T7NSVVS.png?v=1742897821&width=720",
                box2Title: "Women's Dresses",
                box2SubTitle: "Min. 60% Off",
                box2OnTap: () {},

                box3Image:
                "https://i.pinimg.com/736x/01/26/b5/0126b5d299e4f7c8c904facf701e0cf7.jpg",
                box3Title: "Footwear",
                box3SubTitle: "Best Seller",
                box3OnTap: () {},

                box4Image:
                "https://i.pinimg.com/736x/36/c8/1f/36c81f2b4be4cc82748cabb708ad227b.jpg",
                box4Title: "Handbags",
                box4SubTitle: "From ₹499",
                box4OnTap: () {},
              ),
              VerticalSpace(height: 15),
              /// People Also Vied
              DealInnerFourBox(
                boxGradient: ColorUtils.blueSoftGradient,
                heading: "People also view",

                box1Image:
                "https://i.pinimg.com/736x/14/19/31/1419313cedb80067df7862acdc7fc433.jpg",
                box1Title: "Trending Tees",
                box1SubTitle: "Sector 18 Stores",
                box1OnTap: () {},

                box2Image:
                "https://i.pinimg.com/736x/e8/ff/b3/e8ffb33415af726cdf01f64d1edcad7f.jpg",
                box2Title: "Sneaker Zone",
                box2SubTitle: "Near Dadri",
                box2OnTap: () {},

                box3Image:
                "https://i.pinimg.com/736x/9f/15/85/9f158515356c6d9d18ff3150da0c0b01.jpg",
                box3Title: "Daily Essentials",
                box3SubTitle: "Popular nearby",
                box3OnTap: () {},

                box4Image:
                "https://i.pinimg.com/736x/e2/65/1f/e2651f9ef9b999418ef1dc7f1bd911b0.jpg",
                box4Title: "Top Brands",
                box4SubTitle: "Local offers",
                box4OnTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}