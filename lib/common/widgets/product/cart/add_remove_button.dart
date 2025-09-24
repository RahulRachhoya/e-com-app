import 'package:ecommerce/common/widgets/icons/e_circular_icor.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:iconsax/iconsax.dart';

class EProductQuantitywithAddorRemove extends StatelessWidget {
  const EProductQuantitywithAddorRemove({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ECircularIcon(
          icon: (Iconsax.minus),
          width: 32,
          height: 32,
          size: ESizes.md,
          color: EHelperFunctions.isDarkMode(context)
              ? EColors.white
              : EColors.black,
          backgroundColor: EHelperFunctions.isDarkMode(context)
              ? EColors.darkGrey
              : EColors.lightGrey,
        ),
        SizedBox(width: ESizes.spaceBtwItems),
        // Product Quantity
        Text('2', style: Theme.of(context).textTheme.titleSmall),
        SizedBox(width: ESizes.spaceBtwItems),
        // Add or Remove Button
        ECircularIcon(
          icon: (Iconsax.add),
          width: 32,
          height: 32,
          size: ESizes.md,
          color: EHelperFunctions.isDarkMode(context)
              ? EColors.white
              : EColors.black,
          backgroundColor: EHelperFunctions.isDarkMode(context)
              ? EColors.darkGrey
              : EColors.lightGrey,
        ),
      ],
    );
  }
}
