import 'package:ecommerce/common/widgets/product/cart/add_remove_button.dart';
import 'package:ecommerce/common/widgets/product/cart/cart_item.dart';
import 'package:ecommerce/common/widgets/product/e_product_price.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class ECartItem extends StatelessWidget {
  const ECartItem({super.key, this.showAddRemoveButtons = true});

  final bool showAddRemoveButtons;

  @override
  Widget build(BuildContext context) {
    return Column(
          children: [
            // Cart Items - Replace Expanded with a fixed height container or use ListView directly
            SizedBox(
              height: 400, // Set an appropriate fixed height
              child: ListView.separated(
                shrinkWrap: true,
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: 4,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: ESizes.spaceBtwSections),
                itemBuilder: (_, index) => Column(
                  children: [
                    // Card Container with decoration
                    ECartItems(),
                    if (showAddRemoveButtons)
                    const SizedBox(height: ESizes.spaceBtwItems),

                    if (showAddRemoveButtons)
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            // Extra Space
                            SizedBox(width: 70),
                            // Add or Remove Button
                            EProductQuantitywithAddorRemove(),
                          ],
                        ),
                        // Product Total Prices
                        EProductPrice(price: '256'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
  }
}