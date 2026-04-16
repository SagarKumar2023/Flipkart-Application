import 'package:flipkar_project/utils/spacing_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class ExploreOurStoresUi extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
 // final String title;

  const ExploreOurStoresUi({
    super.key,
    required this.onTap,
    required this.image,
    //required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 165,
      child:bounce.Bounce(
        onPressed:onTap,
        duration: Duration(milliseconds: 100),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Color(0xffD31730),
          ),
          child: Column(
            children: [
              Container(
                height: 130,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(12),
                    topLeft: Radius.circular(12),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(20),
                    topLeft: Radius.circular(20),
                  ),
                  child: Image.network(
                    image,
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
              ),
              Divider(color: Color(0xffF2AA42),height: 2.5,),
              VerticalSpace(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}