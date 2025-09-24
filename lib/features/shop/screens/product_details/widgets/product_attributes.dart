import 'package:ecommerce/common/widgets/chips/choice_chips.dart';
import 'package:ecommerce/common/widgets/custom_shapes/container/circular_container.dart';
import 'package:ecommerce/common/widgets/product/e_product_price.dart';
import 'package:ecommerce/common/widgets/texts/e_product_title_text.dart';
import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';

class EProductAttributes extends StatelessWidget {
  const EProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        //   Selected Attribute Price
        SizedBox(height: ESizes.spaceBtwItems),
        ECircularContainer(
          padding: EdgeInsets.all(ESizes.md),
          backgroundColor: dark ? EColors.darkerGrey : EColors.grey,
          child: Column(
            children: [
              //   Title, Price and Stock Status
              Row(
                children: [
                  ESectionHeading(title: 'Variation', showActionButton: false),
                  SizedBox(width: ESizes.spaceBtwItems),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          EProductTitleText(title: 'Price : ', smallSize: true),
                          SizedBox(height: ESizes.spaceBtwItems),
                          Row(
                            children: [
                              //   Actual Price
                              Text(
                                '₹2500',
                                style: Theme.of(context).textTheme.titleSmall!
                                    .apply(
                                      decoration: TextDecoration.lineThrough,
                                    ),
                              ),
                              //   Sale Price
                              SizedBox(width: ESizes.spaceBtwItems),
                              EProductPrice(price: '1500'),
                            ],
                          ),
                        ],
                      ),
                      // Stock
                      Row(
                        children: [
                          EProductTitleText(title: 'Stock : ', smallSize: true),
                          Text(
                            'In Stock ',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              //   Variation Descriptions
              EProductTitleText(
                title:
                    'This is Product Description of the Product and it can go up to max 4 lines.',
                smallSize: true,
                maxLines: 4,
              ),
            ],
          ),
        ),
        SizedBox(height: ESizes.spaceBtwItems),

        // Attributes
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ESectionHeading(title: 'Colors', showActionButton: false),
            SizedBox(height: ESizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
                EColorChips(
                  text: 'Green',
                  selected: true,
                  onSelected: (value) {},
                ),
                EColorChips(
                  text: 'Blue',
                  selected: false,
                  onSelected: (value) {},
                ),
                EColorChips(
                  text: 'Red',
                  selected: false,
                  onSelected: (value) {},
                ),
              ],
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ESectionHeading(title: 'Sizes', showActionButton: false),
            SizedBox(height: ESizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
                EColorChips(
                  text: 'EU 34',
                  selected: true,
                  onSelected: (value) {},
                ),
                EColorChips(
                  text: 'EU 36',
                  selected: false,
                  onSelected: (value) {},
                ),
                EColorChips(
                  text: 'EU 40',
                  selected: false,
                  onSelected: (value) {},
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
