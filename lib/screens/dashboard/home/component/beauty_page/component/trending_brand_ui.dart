import 'package:flipkar_project/screens/dashboard/home/component/beauty_page/component/tob_10_beauty_static_data.dart';
import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/screen_size_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class TrendingBrandUi extends StatelessWidget {
  final TrendingBrandModel item;

  const TrendingBrandUi({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (screenWidth(context) / 2) - 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Stack(
           children: [
             bounce.Bounce(
               onPressed:(){},
               duration: Duration(milliseconds: 100),
               child: Container(
                 height: 170,
                 margin: EdgeInsets.only(top: 15),
                 decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(13),
                     // image: DecorationImage(
                     //   image: NetworkImage(item.imageUrl),
                     //   fit: BoxFit.cover,
                     // ),
                     gradient: ColorUtils.trendingBrandGradient
                 ),
                 child: Column(
                   mainAxisAlignment: MainAxisAlignment.end,
                   children: [
                     Container(
                       height: 145,
                       decoration: BoxDecoration(
                           borderRadius: BorderRadius.circular(13),
                           //color: Colors.white,
                           // image: DecorationImage(
                           //   image: NetworkImage(item.imageUrl),
                           //   fit: BoxFit.cover,
                           // ),
                         image: DecorationImage(
                           image: AssetImage(item.imageUrl),
                           fit: BoxFit.contain,
                         ),
                       ),
                     )
                   ],
                 ),
               ),
             ),
             Align(
               alignment: Alignment.bottomLeft,
               child: Container(
                 margin: const EdgeInsets.only(left: 10),
                 padding: const EdgeInsets.only(left: 10,right: 10),
                 decoration: const BoxDecoration(
                   borderRadius: BorderRadius.all(
                     Radius.circular(10),
                   ),
                   color: ColorUtils.white,
                 ),
                 child: Image.asset(
                   item.imageLogoUrl,
                   height: 40,
                   width: 40,
                   fit: BoxFit.contain,
                   errorBuilder: (context, error, stackTrace) {
                     return const Icon(
                       Icons.image_not_supported,
                       size: 30,
                       color: Colors.grey,
                     );
                   },
                 ),
               ),
             ),
             /// network
             // Align(
             //   alignment: Alignment.bottomLeft,
             //   child: Container(
             //     margin: const EdgeInsets.only(left: 10),
             //     padding: const EdgeInsets.symmetric(
             //       horizontal: 14,
             //       vertical: 4,
             //     ),
             //     decoration: const BoxDecoration(
             //       borderRadius: BorderRadius.all(
             //         Radius.circular(8),
             //       ),
             //       color: ColorUtils.white,
             //     ),
             //     child: Image.network(
             //       item.imageLogoUrl,
             //       height: 40,
             //       width: 40,
             //       fit: BoxFit.cover,
             //       errorBuilder: (context, error, stackTrace) {
             //         return const Icon(
             //           Icons.image_not_supported,
             //           size: 30,
             //           color: Colors.grey,
             //         );
             //       },
             //     ),
             //   ),
             // )
           ],
         ),
          const SizedBox(height: 5),
          Center(
            child: TextWidget(
              text: item.title,
              fontSize: 16,
              textAlign: TextAlign.center,
              fontWeight: FontWeight.w800,
              textColor: ColorUtils.black,
            ),
          ),
        ],
      ),
    );
  }
}