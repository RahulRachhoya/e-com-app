import 'package:ecommerce/common/styles/shadows.dart';
import 'package:ecommerce/common/widgets/custom_shapes/container/circular_container.dart';
import 'package:ecommerce/common/widgets/icons/e_circular_icor.dart';
import 'package:ecommerce/common/widgets/images/erounded_slider.dart';
import 'package:ecommerce/common/widgets/product/e_product_price.dart';
import 'package:ecommerce/common/widgets/texts/e_brand_title_verification_Icon.dart';
import 'package:ecommerce/common/widgets/texts/e_product_title_text.dart';
import 'package:ecommerce/features/shop/screens/product_details/product_details.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/images_string.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';

class EProdcutCardVertical extends StatelessWidget {
  const EProdcutCardVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    // Container with the Size paddings , colors , edges, radius and shadow
    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailsScreen()),
      child: Container(
        width: 180,
        padding: EdgeInsets.all(0.1),
        decoration: BoxDecoration(
          boxShadow: [EShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(ESizes.productImageRadius),
          color: dark ? EColors.darkerGrey : EColors.white,
        ),

        child: Column(
          children: [
            // Thumbnail , Wishlist Button, Discount Tag
            ECircularContainer(
              height: 180,
              padding: EdgeInsets.all(0.1),
              backgroundColor: dark ? EColors.darkGrey : EColors.lightGrey,
              child: Stack(
                children: [
                  // Thumbnail Image
                  ERoundedImage(
                    imageUrl: EImages.product1,
                    applyImageRadius: false,
                  ),

                  // Sale Tag
                  Positioned(
                    top: 12,
                    child: ECircularContainer(
                      radius: ESizes.sm,
                      backgroundColor: EColors.primary.withOpacity(0.8),
                      padding: EdgeInsets.symmetric(
                        horizontal: ESizes.sm,
                        vertical: ESizes.xs,
                      ),
                      child: Text(
                        '25%',
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge!.apply(color: EColors.dark),
                      ),
                    ),
                  ),

                  // Favourite Icon Button
                  Positioned(
                    top: 0,
                    right: 0,
                    child: ECircularIcon(
                      icon: Iconsax.heart5,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: ESizes.spaceBtwItems / 2),

            // Details
            Padding(
              padding: EdgeInsets.only(left: ESizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EProductTitleText(title: 'Leather Jacket', smallSize: true),
                  SizedBox(height: ESizes.spaceBtwItems / 2),
                  EProductBrandTitleWithVerificationIcon(title: 'Nike'),
                ],
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Price
                Padding(
                  padding: const EdgeInsets.only(left: ESizes.sm),
                  child: EProductPrice(price: '35'),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: EColors.dark,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(ESizes.cardRadiusMd),
                      bottomRight: Radius.circular(ESizes.productImageRadius),
                    ),
                  ),
                  child: SizedBox(
                    width: ESizes.iconLg * 1.2,
                    height: ESizes.iconLg * 1.2,
                    child: Center(
                      child: Icon(Iconsax.add, color: EColors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
