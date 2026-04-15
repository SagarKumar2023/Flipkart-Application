import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/category_item_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/featured_brands_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/component/list_boxes_ui.dart';
import 'package:flipkar_project/screens/dashboard/home/component/fashion_page/fashion_page.dart';
import 'package:flipkar_project/screens/dashboard/home/component/mobiles_page/component/top_deals_ui.dart';

class MobilesPageStaticData {
  static const List<String> bannerList = [
    "https://i.pinimg.com/736x/e5/55/a1/e555a1f73dfceb2dbc688be20b3ab993.jpg",
    "https://i.pinimg.com/736x/3c/e9/81/3ce98158deb5bf25aa08e4c15cccd025.jpg",
    "https://i.pinimg.com/1200x/62/cf/43/62cf4360f04589f62c83b22956a35647.jpg",
    "https://i.pinimg.com/1200x/89/bb/b3/89bbb3b2224aceb8e4b3926411ce05c7.jpg",
  ];

  static const List<String> bankDiscountList = [
    "https://i.pinimg.com/736x/8e/90/3e/8e903e230f1ec7100b82a716092ae379.jpg",
    "https://i.pinimg.com/736x/ad/89/65/ad89657678c61b0aa45e2e106f8bfda0.jpg",
    "https://i.pinimg.com/1200x/2d/27/89/2d2789a288885c517574afa77597aa51.jpg",
    "https://i.pinimg.com/1200x/bb/c4/80/bbc480c2e2114bc1dcee217ca4cf6a81.jpg",
  ];

  static const List<String> upcomingLaunchesList = [
    "https://i.pinimg.com/736x/0b/c1/80/0bc1801ce85dedf0fc3142151ef030a6.jpg",
    "https://i.pinimg.com/1200x/47/06/58/470658170e278b98036a3fbf367e436d.jpg",
    "https://i.pinimg.com/736x/66/e4/0f/66e40f7034d6bf513848d6cec8cd26e9.jpg",
    "https://i.pinimg.com/736x/c8/cb/14/c8cb1490828284bc7e7738c5d0a045d0.jpg",
  ];

  static final List<CategoryItemModel> categoryListOne = [
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/cb/2a/d0/cb2ad0bbc24149758f88797d22b54ab7.jpg",
      title: "iPhone 15 Pro Max",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/24/22/32/24223258deb2711a6cfb6ffe2ba3b5e9.jpg",
      title: "Samsung S24 Ultra",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/e3/67/75/e36775c9edca345799bee128bb58502b.jpg",
      title: "Pixel 8 Pro",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/75/ac/02/75ac02a349e386250895450a6b68e54b.jpg",
      title: "OnePlus 12",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/6b/fd/5b/6bfd5bea7c49fd8416dafe27397bee63.jpg",
      title: "Xiaomi 14 Ultra",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/3f/69/79/3f697922714c81bd169626b3f6ade902.jpg",
      title: "iPhone 14 Pro",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/1f/69/d1/1f69d1b2717c5be010d9787e0b30b3c1.jpg",
      title: "Vivo X100 Pro",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/e1/20/8c/e1208cb36add77ca73853236f2f26a70.jpg",
      title: "Oppo Find X7",
    ),
  ];

  static final List<CategoryItemModel> categoryListTwo = [
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/2b/40/b5/2b40b56d9d60dac8b157cbc9fe5fc877.jpg",
      title: "Galaxy Z Fold 6",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/33/c1/ec/33c1eceebc2020ef73e4e7bb6438fee2.jpg",
      title: "iPhone 15",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/a4/43/37/a4433724bbc8c42b037b3976a1f39e70.jpg",
      title: "OnePlus 12R",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/8c/46/1f/8c461f10cd01867b7649238a7d83b8a2.jpg",
      title: "Pixel 8",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/81/ad/6d/81ad6dd82bcbce05b5945f62f35b4d88.jpg",
      title: "Redmi Note 13 Pro",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/37/ab/bb/37abbb04809c3c0216e333786c0a55b4.jpg",
      title: "Vivo V30 Pro",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/736x/82/c4/6b/82c46b63487eb7c9b66128dc2e9b8d60.jpg",
      title: "Oppo Reno 11",
    ),
    CategoryItemModel(
      imageUrl: "https://i.pinimg.com/1200x/c0/f2/84/c0f284f681c2a8f2ae98744c0814bd36.jpg",
      title: "Realme GT 6",
    ),
  ];

  static final List<FeaturedBrandItem> featuredBrandList = [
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

  static final List<FeaturedBrandItem> newArrivalsList = [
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

  static final List<TopDealsProductModel> topDealsList = [
    TopDealsProductModel(
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-15-pro-max.jpg",
      price: "₹1,49,999",
      productTitle: "iPhone 15 Pro Max",
    ),
    TopDealsProductModel(
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/oneplus-12.jpg",
      price: "₹64,999",
      productTitle: "OnePlus 12",
    ),
    TopDealsProductModel(
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/oneplus-12.jpg",
      price: "₹64,999",
      productTitle: "OnePlus 12",
    ),
    TopDealsProductModel(
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/google-pixel-8-pro.jpg",
      price: "₹89,999",
      productTitle: "Pixel 8 Pro",
    ),
  ];

  static const List<String> salesOfTheDayList = [
    "https://i.pinimg.com/1200x/b3/1b/6f/b31b6f877d5eaad01aae32c538dc245c.jpg",
    "https://i.pinimg.com/736x/7a/4a/cc/7a4acc4676376f038414ddc05dcbc32e.jpg",
    "https://i.pinimg.com/736x/43/69/2a/43692aebb234bc64bfdd166fad56c618.jpg",
    "https://i.pinimg.com/1200x/cf/d8/03/cfd803aad248115853885a1c6e49b852.jpg",
  ];

  static final List<SunShineProductModel> sunshineSpecialDealList = [
    SunShineProductModel(
      rating: "4.4",
      imageUrl: "https://i.pinimg.com/1200x/5b/d8/93/5bd893c5ec4277bc4cff54fbb3e79afb.jpg",
      price: "29,999",
      batteryMah: "5000mAh Battery",
      productName: "Samsung S24 Ultra",
    ),
    SunShineProductModel(
      rating: "4.1",
      imageUrl: "https://i.pinimg.com/1200x/d0/19/e9/d019e9eb433a315fc0b67750fe80b978.jpg",
      price: "49,999",
      batteryMah: "4422mAh Battery",
      productName: "iPhone 15 Pro Max",
    ),
    SunShineProductModel(
      rating: "3.4",
      imageUrl: "https://i.pinimg.com/1200x/75/ac/02/75ac02a349e386250895450a6b68e54b.jpg",
      price: "64,999",
      batteryMah: "5400mAh Battery",
      productName: "OnePlus 12",
    ),
    SunShineProductModel(
      rating: "2.1",
      imageUrl: "https://i.pinimg.com/736x/e3/67/75/e36775c9edca345799bee128bb58502b.jpg",
      price: "89,999",
      batteryMah: "5050mAh Battery",
      productName: "Pixel 8 Pro",
    ),
    SunShineProductModel(
      rating: "4.2",
      imageUrl: "https://i.pinimg.com/736x/e4/76/be/e476bed2ec1dc6461d80fe0d98003077.jpg",
      price: "99,999",
      batteryMah: "5300mAh Battery",
      productName: "Xiaomi 14 Ultra",
    ),
    SunShineProductModel(
      rating: "4.0",
      imageUrl: "https://i.pinimg.com/736x/7c/20/6d/7c206ddc7bd763ce2f509f79d067c1d3.jpg",
      price: "79,999",
      batteryMah: "5400mAh Battery",
      productName: "Vivo X100 Pro",
    ),
    SunShineProductModel(
      rating: "4.4",
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/oppo-find-x7-ultra.jpg",
      price: "84,999",
      batteryMah: "5000mAh Battery",
      productName: "Oppo Find X7",
    ),
    SunShineProductModel(
      rating: "7.4",
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/realme-gt-6.jpg",
      price: "39,999",
      batteryMah: "5500mAh Battery",
      productName: "Realme GT 6",
    ),
    SunShineProductModel(
      rating: "1.4",
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/iqoo-12.jpg",
      price: "52,999",
      batteryMah: "5000mAh Battery",
      productName: "iQOO 12",
    ),
    SunShineProductModel(
      rating: "1.1",
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/motorola-edge-50-fusion.jpg",
      price: "24,999",
      batteryMah: "7000mAh Silicon-Carbon Battery",
      productName: "Edge 70 Fusion",
    ),
  ];

  static final List<String> weddingCollectionList = [
    "https://i.pinimg.com/1200x/8d/59/92/8d5992a17751a4af3acd7876d54b67f4.jpg",
    "https://i.pinimg.com/736x/21/24/54/21245402bd0dd64eec4d1f333119b589.jpg",
    "https://i.pinimg.com/1200x/6e/7c/32/6e7c32bd90170600db654b1cb602e159.jpg",
    "https://www.nightbubo.com/cdn/shop/files/RQ1155-Pink-281.jpg?v=1755967078&width=832",
    "https://i.pinimg.com/736x/a0/4a/58/a04a581f4ffbf55e40d90063370d8c4e.jpg",
  ];

  static final List<ListBoxesUiModel> listBoxesList = [
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/1200x/df/13/aa/df13aaff3a5a844810b9a15218ca2ac3.jpg",
      beforePrice: "15999",
      afterPrice: "13299",
      productName: "Samsung Galaxy M14",
      productTitle: "6GB RAM | 128GB Storage",
      ratingCount: "4.2",
      ratingTotal: "1,150",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/f2/7f/b5/f27fb519b5f345425b4c9b5f134e879a.jpg",
      beforePrice: "18999",
      afterPrice: "15499",
      productName: "Redmi Note 13",
      productTitle: "8GB RAM | 256GB Storage",
      ratingCount: "4.4",
      ratingTotal: "2,430",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/3b/f2/4d/3bf24d4f8118759041f788121aa2d10a.jpg",
      beforePrice: "24999",
      afterPrice: "21999",
      productName: "Realme Narzo 70",
      productTitle: "8GB RAM | 128GB Storage",
      ratingCount: "4.3",
      ratingTotal: "3,210",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/5f/7a/41/5f7a4115869ff7dab989c4cb82b833c3.jpg",
      beforePrice: "29999",
      afterPrice: "26999",
      productName: "iQOO Z9",
      productTitle: "12GB RAM | 256GB Storage",
      ratingCount: "4.5",
      ratingTotal: "4,820",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/05/ef/72/05ef72c2bb2285e805477c69024dbf68.jpg",
      beforePrice: "45999",
      afterPrice: "42999",
      productName: "OnePlus Nord 4",
      productTitle: "12GB RAM | 256GB Storage",
      ratingCount: "4.6",
      ratingTotal: "6,540",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/1200x/33/c1/ec/33c1eceebc2020ef73e4e7bb6438fee2.jpg",
      beforePrice: "69999",
      afterPrice: "64999",
      productName: "iPhone 15",
      productTitle: "128GB | Blue",
      ratingCount: "4.7",
      ratingTotal: "9,850",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/1200x/b6/e6/d3/b6e6d33c5c6b1142804786bc43a177f4.jpg",
      beforePrice: "20999",
      afterPrice: "17999",
      productName: "Moto G85",
      productTitle: "8GB RAM | 128GB",
      ratingCount: "4.1",
      ratingTotal: "980",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/736x/ad/83/36/ad8336ceb0f5d6dbcd3ffe32448d2124.jpg",
      beforePrice: "39999",
      afterPrice: "35999",
      productName: "Nothing Phone 2a",
      productTitle: "8GB RAM | 256GB",
      ratingCount: "4.4",
      ratingTotal: "5,760",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/1200x/5b/d8/93/5bd893c5ec4277bc4cff54fbb3e79afb.jpg",
      beforePrice: "54999",
      afterPrice: "49999",
      productName: "Samsung S24",
      productTitle: "8GB RAM | 256GB",
      ratingCount: "4.8",
      ratingTotal: "7,340",
    ),
    ListBoxesUiModel(
      imageUrl: "https://i.pinimg.com/1200x/2a/4a/3c/2a4a3cb1a2aa3c34af6e6a70e9b4ee77.jpg",
      beforePrice: "17999",
      afterPrice: "14999",
      productName: "POCO X6",
      productTitle: "6GB RAM | 128GB",
      ratingCount: "4.3",
      ratingTotal: "2,890",
    ),
  ];

  static final List<VerticalBannerModel> verticalList = [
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


}

class SunShineProductModel {
  final String imageUrl;
  final String price;
  final String batteryMah;
  final String productName;
  final String rating;


  SunShineProductModel({
    required this.imageUrl,
    required this.price,
    required this.batteryMah,
    required this.productName,
    required this.rating
  });
}