import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/common/widgets/product/cart/add_remove_button.dart';
import 'package:ecommerce/common/widgets/product/cart/cart_item.dart';
import 'package:ecommerce/common/widgets/product/e_product_price.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EAppbar(
        title: Text('Cart', style: Theme.of(context).textTheme.headlineSmall),
        showBackArrow: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(ESizes.defaultSpace),
        child: Column(
          children: [
            // Cart Items - Use Expanded instead of SingleChildScrollView + ListView
            Expanded(
              child: ListView.separated(
                itemCount: 4,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: ESizes.spaceBtwSections),
                itemBuilder: (_, index) => Column(
                  children: [
                    // Card Container with decoration
                    ECartItems(),
                    SizedBox(height: ESizes.spaceBtwItems),

                    Row(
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
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(ESizes.defaultSpace),
        child: ElevatedButton(
          onPressed: () {},
          child: Text(' Checkout 250.0₹'),
        ),
      ),
    );
  }
}
