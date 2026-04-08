import 'package:flipkar_project/utils/color_utils.dart';
import 'package:flipkar_project/utils/work_limit_utils.dart';
import 'package:flipkar_project/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;

class CategoryItemUi extends StatelessWidget {
  final CategoryItemModel item;
  final VoidCallback? onTap;

  const CategoryItemUi({
    super.key,
    required this.item,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        bounce.Bounce(
          onPressed: onTap ?? () {},
          duration: const Duration(milliseconds: 100),
          child: Container(
            height: 50,
            width: 50,
            decoration: const BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(10),
                topLeft: Radius.circular(10),
              ),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(
                Radius.circular(10),
              ),
              child: Image.network(
                item.imageUrl,
                fit: BoxFit.cover,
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
        ),
        const SizedBox(height: 5),
        TextWidget(
          text: limitLength(item.title),
          fontSize: 12,
          fontWeight: FontWeight.w500,
          textColor: ColorUtils.black,
        ),
      ],
    );
  }
}

class CategoryItemModel {
  final String imageUrl;
  final String title;

  CategoryItemModel({
    required this.imageUrl,
    required this.title,
  });
}