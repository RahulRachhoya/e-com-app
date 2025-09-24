import 'package:ecommerce/common/widgets/Brand/e_prodcut_brand_card.dart';
import 'package:ecommerce/common/widgets/custom_shapes/container/circular_container.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';

class EBrandShowCase extends StatelessWidget {
  const EBrandShowCase({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return ECircularContainer(
      showBorder: true,
      borderColor: EColors.darkerGrey,
      backgroundColor: Colors.transparent,
      padding: EdgeInsets.all(ESizes.defaultSpace),
      margin: EdgeInsets.only(bottom: ESizes.spaceBtwItems),
      child: Column(
        children: [
          EBrandCard(showBorder: false),
          SizedBox(height: ESizes.spaceBtwItems,),
          //  Brand Top 3 Product Images
          Row(children: images.map((image) => brandTopProductImageWidget(image, context)).toList())
        ],
      ),
    );
  }

  Widget brandTopProductImageWidget(String image, context) {
    return Expanded(
      child: ECircularContainer(
        height: 100,
        padding: EdgeInsets.all(ESizes.md),
        margin: EdgeInsets.only(right: ESizes.sm),
        backgroundColor: EHelperFunctions.isDarkMode(context)
            ? EColors.black
            : EColors.white,
        child: Image(image: AssetImage(image), fit: BoxFit.contain),
      ),
    );
  }
}
