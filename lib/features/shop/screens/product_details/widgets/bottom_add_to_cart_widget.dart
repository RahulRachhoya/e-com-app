import 'package:ecommerce/common/widgets/icons/e_circular_icor.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EBottomAddToCart extends StatelessWidget {
  const EBottomAddToCart({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: ESizes.defaultSpace / 2,
        horizontal: ESizes.defaultSpace,
      ),
      decoration: BoxDecoration(
        color: dark ? EColors.darkerGrey : EColors.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(ESizes.cardRadiusLg),
          topLeft: Radius.circular(ESizes.cardRadiusLg),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ECircularIcon(
                icon: Iconsax.minus,
                backgroundColor: EColors.darkGrey,
                width: 40,
                height: 40,
                color: dark ? EColors.white : EColors.black,
              ),
              SizedBox(width: ESizes.spaceBtwItems),
              Text('1', style: Theme.of(context).textTheme.titleSmall),
              SizedBox(width: ESizes.spaceBtwItems),
              ECircularIcon(
                icon: Iconsax.add,
                backgroundColor: dark ? EColors.darkerGrey : EColors.black,
                width: 40,
                height: 40,
                color: dark ? EColors.white : EColors.black,
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(ESizes.md),
              backgroundColor: EColors.black,
              side: BorderSide(
                color: dark ? EColors.darkerGrey : EColors.black,
              ),
            ),
            child: Text('Add to cart'),
          ),
        ],
      ),
    );
  }
}
