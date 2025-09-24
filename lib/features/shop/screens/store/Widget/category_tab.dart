import 'package:ecommerce/common/widgets/Brand/e_top_product_image.dart';
import 'package:ecommerce/common/widgets/layouts/grid_layout.dart';
import 'package:ecommerce/common/widgets/product/product_cards/product_card_vertical.dart';
import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/utils/constants/images_string.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class CategoryTab extends StatelessWidget {
  const CategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: EdgeInsets.all(ESizes.defaultSpace),
          child: Column(
            children: [
              //   Brands with Product Count
              EBrandShowCase(
                images: [EImages.product3, EImages.product4, EImages.product5],
              ),
              SizedBox(height: ESizes.spaceBtwItems),

              // Products
              ESectionHeading(title: 'You Might like', onPressed: () {}),
              SizedBox(height: ESizes.spaceBtwItems),

              EGridLayout(
                itemCount: 4,
                itemBuilder: (_, index) => EProdcutCardVertical(),
              ),
              SizedBox(height: ESizes.spaceBtwItems,)
            ],
          ),
        ),
      ],
    );
  }
}
