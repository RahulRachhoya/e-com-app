import 'package:ecommerce/common/widgets/images/erounded_slider.dart';
import 'package:ecommerce/common/widgets/texts/e_brand_title_verification_Icon.dart';
import 'package:ecommerce/common/widgets/texts/e_product_title_text.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/images_string.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ECartItems extends StatelessWidget {
  const ECartItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(ESizes.sm),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ESizes.cardRadiusMd),
        color: EHelperFunctions.isDarkMode(context)
            ? EColors.darkGrey.withOpacity(0.3)
            : EColors.lightGrey.withOpacity(0.3),
      ),
      child: Row(
        children: [
          // Image
          ERoundedImage(
            imageUrl: EImages.product1,
            width: 60,
            height: 60,
            padding: const EdgeInsets.all(ESizes.sm),
            backgroundColor: EHelperFunctions.isDarkMode(context)
                ? EColors.darkGrey
                : EColors.white,
          ),
          const SizedBox(width: ESizes.spaceBtwItems),

          // Title, Price, & Size - Wrap in Expanded
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const EProductBrandTitleWithVerificationIcon(title: 'Nike'),
                const SizedBox(height: ESizes.spaceBtwItems / 2),
                const EProductTitleText(
                  title: 'Pure Leather Jacket',
                  maxLines: 1,
                ),
                const SizedBox(height: ESizes.spaceBtwItems / 2),
                // Attributes with proper spacing
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Color: ',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      TextSpan(
                        text: 'Green',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      TextSpan(
                        text: '  •  ',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      TextSpan(
                        text: 'Size: ',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      TextSpan(
                        text: 'UK 08',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
