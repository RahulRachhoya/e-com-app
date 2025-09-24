import 'package:ecommerce/common/widgets/custom_shapes/container/circular_container.dart';
import 'package:ecommerce/common/widgets/images/e_circular_image.dart';
import 'package:ecommerce/common/widgets/product/e_product_price.dart';
import 'package:ecommerce/common/widgets/texts/e_brand_title_verification_Icon.dart';
import 'package:ecommerce/common/widgets/texts/e_product_title_text.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/enums.dart';
import 'package:ecommerce/utils/constants/images_string.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';

class EProductMetaData extends StatelessWidget {
  const EProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = EHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Price and Sale Price
        Row(
          children: [
            ECircularContainer(
              radius: ESizes.sm,
              backgroundColor: EColors.secondaryLight.withOpacity(0.8),
              padding: EdgeInsets.symmetric(
                horizontal: ESizes.sm,
                vertical: ESizes.xs,
              ),
              child: Text(
                '25%',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge!.apply(color: EColors.black),
              ),
            ),
            SizedBox(width: ESizes.spaceBtwItems),

            // Price
            Text(
              '₹250',
              style: Theme.of(context).textTheme.titleSmall!.apply(
                decoration: TextDecoration.lineThrough,
              ),
            ),
            SizedBox(width: ESizes.spaceBtwItems),
            EProductPrice(price: '175', isLarge: true),
          ],
        ),
        SizedBox(height: ESizes.spaceBtwItems / 1.5),
        // Title
        EProductTitleText(title: 'Pure Leather Jacket'),
        SizedBox(height: ESizes.spaceBtwItems / 1.5),

        // Stock Status
        Row(
          children: [
            EProductTitleText(title: 'Status'),
            SizedBox(width: ESizes.spaceBtwItems),
            Text('In Stock', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        SizedBox(height: ESizes.spaceBtwItems / 1.5),

        // Brand
        Row(
          children: [
            ECircularImage(
              image: EImages.shoeIcon,
              width: 32,
              height: 32,
              overlayColor: darkMode ? EColors.white : EColors.black,
            ),
            SizedBox(width: ESizes.spaceBtwItems),
            Expanded(
              child: EProductBrandTitleWithVerificationIcon(
                title: 'Nike',
                brandTextSize: TextSizes.medium,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
