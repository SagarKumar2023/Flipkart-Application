import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/category_item_ui.dart';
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

  final List<String> bannerList = [
    "https://i.pinimg.com/1200x/95/f9/16/95f916f0e120311e8c76893a412e3077.jpg",
    "https://i.pinimg.com/1200x/81/04/09/8104098f36e1a72a360f4e0ae1f6af85.jpg",
    "https://i.pinimg.com/736x/db/9d/94/db9d9409bc9d25f28dc240ba51f6bbe7.jpg",
    "https://i.pinimg.com/736x/ea/cf/da/eacfda8b71d58aa05a72ca5142d8a872.jpg",
    "https://i.pinimg.com/1200x/e1/4d/94/e14d94869c5d9879fab1b6f11465af6b.jpg",
  ];

  final List<CategoryItemModel> categoryListOne = [
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/f9/03/27/f90327a72ce1dc043dcc8ef5026bc81b.jpg",
      title: "Shirts",
    ),
    CategoryItemModel(
      imageUrl: "https://img.fantaskycdn.com/5ac91357832ea78d385a9e2bfc60af6c_1024x.jpeg",
      title: "Shoes",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/f8/0b/88/f80b88f9f381b420abf285c9731db135.jpg",
      title: "Watches",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/24/6e/9e/246e9e303d34cc44519db7733cf657cb.jpg",
      title: "Dresses",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/3d/76/bc/3d76bcdeda6391cc1f58cca14fbbd394.jpg",
      title: "Jackets",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/f5/21/24/f52124838ee7fa6ccf10cd70b21d66b2.jpg",
      title: "Heels",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/50/fd/d3/50fdd337765227c2f1a6f3a4328892bc.jpg",
      title: "Bags",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/0f/7e/0c/0f7e0c945dab08fdb544d639c6c7b021.jpg",
      title: "Jewelry",
    ),
  ];

  final List<CategoryItemModel> categoryListTwo = [
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/bb/c9/cc/bbc9cc6cde6b84e4166b33a136cd6b03.jpg",
      title: "T-Shirts",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/91/08/98/9108989022ba54c59bda8d8d3e83d536.jpg",
      title: "Sneakers",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/5a/50/d8/5a50d89d45cf602fb6233abf7418e7e0.jpg",
      title: "Smartwatch",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/71/80/1e/71801e14e859267e3532217608804594.jpg",
      title: "Kurtis",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/3d/76/bc/3d76bcdeda6391cc1f58cca14fbbd394.jpg",
      title: "Blazers",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/42/12/17/42121713218ee5c5661029671d59187e.jpg",
      title: "Sandals",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/5e/96/b8/5e96b88319a78af49bbae08a81d6c75b.jpg",
      title: "Handbags",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/a8/d1/19/a8d11941fb777f3be61ce4de6a5ae12e.jpg",
      title: "Earrings",
    ),
  ];

  final List<FeaturedBrandItem> featuredBrandList = [
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/70/e0/ea/70e0ea9dd6aad3abd01da2915a8f0ce1.jpg",
      logoImage: "https://i.pinimg.com/1200x/47/7a/e4/477ae42850a5fefc8db7327c9d222742.jpg",
      title: "Titan",
      subTitle: "30-50% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/90/d1/93/90d19316ed00fcb32dd085a06ef1e4ce.jpg",
      logoImage: "https://i.pinimg.com/1200x/15/e0/92/15e0927920fd625137073b3616eece27.jpg",
      title: "Fastrack",
      subTitle: "20-40% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/8b/4a/7d/8b4a7d9dd3156b6819d95172a7252111.jpg",
      logoImage: "https://i.pinimg.com/736x/f4/d2/75/f4d2753ed9a03cf256e5f31039f06510.jpg",
      title: "Casio",
      subTitle: "Min 60% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://images.unsplash.com/photo-1523170335258-f5ed11844a49",
      logoImage: "https://i.pinimg.com/1200x/33/85/6e/33856e7db9c9149ac4174ef49f43c74a.jpg",
      title: "Rolex",
      subTitle: "Up to 35% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/ce/0e/f2/ce0ef26f3378446581c96af56dbd73ac.jpg",
      logoImage: "https://i.pinimg.com/1200x/75/64/8d/75648d2dad801a0d3c96f83051f56fd8.jpg",
      title: "Seiko",
      subTitle: "Flat 45% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/0a/c5/df/0ac5df0d332fe099a5498f3698520741.jpg",
      logoImage: "https://i.pinimg.com/1200x/ed/a2/18/eda218f4c1fa43a81bdc6f3fa702ac07.jpg",
      title: "Sonata",
      subTitle: "Min 50% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/a0/2c/83/a02c83b8809a3d8a6c40b800cb3869d7.jpg",
      logoImage: "https://i.pinimg.com/1200x/0f/37/49/0f374912dc9c48dbd7f146142c9c83c3.jpg",
      title: "Timex",
      subTitle: "40-70% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/73/fe/24/73fe24df19eace09e096f477696ab800.jpg",
      logoImage: "https://i.pinimg.com/736x/87/d1/31/87d131d3b98c55e9a5a2d0c155206d3e.jpg",
      title: "Fossil",
      subTitle: "Up to 55% Off",
    ),
  ];

  final List<FeaturedBrandItem> newArrivalsList = [
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/6b/2b/5a/6b2b5af285a6b97dde59163bf1a674b7.jpg",
      logoImage: "https://i.pinimg.com/1200x/47/7a/e4/477ae42850a5fefc8db7327c9d222742.jpg",
      title: "Classic",
      subTitle: "30-50% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/1200x/77/74/af/7774afb0682bfe34cc5d7878cdca321b.jpg",
      logoImage: "https://i.pinimg.com/1200x/15/e0/92/15e0927920fd625137073b3616eece27.jpg",
      title: "Trendy",
      subTitle: "20-40% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/1200x/f4/72/da/f472da99bb6ff021a700b7f930993e2f.jpg",
      logoImage: "https://i.pinimg.com/736x/f4/d2/75/f4d2753ed9a03cf256e5f31039f06510.jpg",
      title: "Premium",
      subTitle: "Min 60% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/07/d5/94/07d594e35429c129108335a85da611b1.jpg",
      logoImage: "https://i.pinimg.com/1200x/33/85/6e/33856e7db9c9149ac4174ef49f43c74a.jpg",
      title: "Luxury",
      subTitle: "Up to 35% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/ec/20/df/ec20dfdf79673f215e87a79a66d4d6f8.jpg",
      logoImage: "https://i.pinimg.com/1200x/75/64/8d/75648d2dad801a0d3c96f83051f56fd8.jpg",
      title: "Elegant",
      subTitle: "Flat 45% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/a0/2d/54/a02d54d1518e104f80b755dbfae59738.jpg",
      logoImage: "https://i.pinimg.com/1200x/ed/a2/18/eda218f4c1fa43a81bdc6f3fa702ac07.jpg",
      title: "Smart",
      subTitle: "Min 50% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/41/2a/df/412adf7d6d1ca537eee65a29adcd5371.jpg",
      logoImage: "https://i.pinimg.com/1200x/0f/37/49/0f374912dc9c48dbd7f146142c9c83c3.jpg",
      title: "Modern",
      subTitle: "40-70% Off",
    ),
    FeaturedBrandItem(
      bannerImage: "https://i.pinimg.com/736x/99/11/d3/9911d3e5bbacc4bf44ba167639d1ed88.jpg",
      logoImage: "https://i.pinimg.com/736x/87/d1/31/87d131d3b98c55e9a5a2d0c155206d3e.jpg",
      title: "Latest",
      subTitle: "Up to 55% Off",
    ),
  ];

  final List<PriceWiseProductModel> coolCollectionList = [
    PriceWiseProductModel(
      imageUrl: "https://i.pinimg.com/736x/5e/7a/dc/5e7adc1967cd3d46b1e74432dd7a1463.jpg",
      price: "₹299",
      discount: "20-50% Off",
    ),
    PriceWiseProductModel(
      imageUrl:
      "https://i.pinimg.com/736x/93/f5/55/93f5554dc997b20a442fa228ac8e3354.jpg",
      price: "₹499",
      discount: "30-60% Off",
    ),
    PriceWiseProductModel(
      imageUrl:
      "https://img.fantaskycdn.com/91d2c20d638e0b49f96dd5c872f36f4c_1024x.jpeg",
      price: "₹699",
      discount: "Min 40% Off",
    ),
    PriceWiseProductModel(
      imageUrl:
      "https://i.pinimg.com/736x/e0/e0/0b/e0e00b9c2e46d0b382b3d6b1b69cb7c2.jpg",
      price: "₹999",
      discount: "Flat 50% Off",
    ),
  ];

  final List<String> weddingCollectionList = [
    "https://i.pinimg.com/1200x/8d/59/92/8d5992a17751a4af3acd7876d54b67f4.jpg",
    "https://i.pinimg.com/736x/21/24/54/21245402bd0dd64eec4d1f333119b589.jpg",
    "https://i.pinimg.com/1200x/6e/7c/32/6e7c32bd90170600db654b1cb602e159.jpg",
    "https://www.nightbubo.com/cdn/shop/files/RQ1155-Pink-281.jpg?v=1755967078&width=832",
    "https://i.pinimg.com/736x/a0/4a/58/a04a581f4ffbf55e40d90063370d8c4e.jpg",
  ];

  final List<ListBoxesUiModel> listBoxesList = [
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/ac/24/68/ac2468836e7b01ed5ee2dea22013b49a.jpg",
      beforePrice: "1599",
      afterPrice: "270",
      productName: "RRK",
      productTitle: "Women Pink Kurti",
      ratingCount: "4.2",
      ratingTotal: "1,150",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/b4/47/3a/b4473ad7d48b7b4b30538ac4fd82b01f.jpg",
      beforePrice: "1999",
      afterPrice: "499",
      productName: "Zara",
      productTitle: "Casual Floral Dress",
      ratingCount: "4.5",
      ratingTotal: "2,340",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/8f/3d/dd/8f3dddbf42b3df817124d0a105232ea5.jpg",
      beforePrice: "2499",
      afterPrice: "799",
      productName: "H&M",
      productTitle: "Women Oversized Hoodie",
      ratingCount: "4.1",
      ratingTotal: "980",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/1200x/b7/59/dc/b759dc4b336dd01a6b944ef383cf37b3.jpg",
      beforePrice: "1299",
      afterPrice: "349",
      productName: "Puma",
      productTitle: "Sports T-Shirt",
      ratingCount: "4.7",
      ratingTotal: "3,210",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/1200x/79/fd/51/79fd516b52a71dd798d67edd9d7babbf.jpg",
      beforePrice: "2999",
      afterPrice: "999",
      productName: "Nike",
      productTitle: "Running Shoes",
      ratingCount: "4.8",
      ratingTotal: "5,430",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/23/91/d3/2391d3fdf137afbaf55951f548a07cfa.jpg",
      beforePrice: "999",
      afterPrice: "199",
      productName: "Levis",
      productTitle: "Blue Denim Jeans",
      ratingCount: "4.3",
      ratingTotal: "1,780",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/a0/2c/83/a02c83b8809a3d8a6c40b800cb3869d7.jpg",
      beforePrice: "3499",
      afterPrice: "1299",
      productName: "Titan",
      productTitle: "Analog Watch",
      ratingCount: "4.6",
      ratingTotal: "4,120",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/47/33/e5/4733e5918c799d9972e9fae04a19eaff.jpg",
      beforePrice: "899",
      afterPrice: "299",
      productName: "Mast & Harbour",
      productTitle: "Printed Top",
      ratingCount: "4.4",
      ratingTotal: "1,025",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/1200x/29/29/22/2929221bc249402110f0beed67107cc4.jpg",
      beforePrice: "4599",
      afterPrice: "1499",
      productName: "Adidas",
      productTitle: "Sneakers",
      ratingCount: "4.9",
      ratingTotal: "6,540",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/de/8a/ff/de8aff6aa60c57457adebfd2c6b2b658.jpg",
      beforePrice: "999",
      afterPrice: "199",
      productName: "Levis",
      productTitle: "Blue Denim Jeans",
      ratingCount: "4.3",
      ratingTotal: "1,780",
    ),
  ];

  final List<VerticalBannerModel> verticalList = [
    VerticalBannerModel(
      imageUrl: "https://i.pinimg.com/1200x/7f/cf/82/7fcf820ee73c1937b49c313f8dcc072b.jpg",
      title: "Hottest Trend",
      subTitle: "Summer",
    ),
    VerticalBannerModel(
      imageUrl: "https://i.pinimg.com/1200x/af/63/dc/af63dc7ad1b17548504fcf8f49a8002b.jpg",
      title: "New Arrival",
      subTitle: "Fashion",
    ),
    VerticalBannerModel(
      imageUrl: "https://i.pinimg.com/1200x/48/e0/1d/48e01d90a165d4f492bbfcfc1d308dc5.jpg",
      title: "Top Deals",
      subTitle: "Sale",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Banner
        CommonBannerWithIndicator(
          imageList: bannerList,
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
                children: categoryListOne.map((item) {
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
                children: categoryListTwo.map((item) {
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
          items: featuredBrandList,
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
          items: newArrivalsList,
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
              children: coolCollectionList.map((item) {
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
            itemCount: weddingCollectionList.length,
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
                      image: NetworkImage(weddingCollectionList[index]),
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
          children: listBoxesList.map((item) {
            return ListBoxesUi(item: item);
          }).toList(),
        ),

        VerticalSpace(height: 30),

        Column(
          children: verticalList.map((item) {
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
