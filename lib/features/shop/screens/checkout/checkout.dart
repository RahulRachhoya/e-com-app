// lib/features/shop/screens/checkout/checkout.dart
import 'package:ecommerce/common/widgets/appbar/appbar.dart';
// Make sure you import the correct cart items list widget
import 'package:ecommerce/features/shop/screens/cart/widgets/cart_items.dart'; // This should contain ECartItemsWidget
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EAppbar(
        title: Text('Checkout', style: Theme.of(context).textTheme.headlineSmall),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ESizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Items in the Cart
              // Use the widget that now correctly handles a list of items
              // without causing expansion issues.
              const ECartItem(showAddRemoveButtons: true), // Pass true or false as needed for this screen
              const SizedBox(height: ESizes.spaceBtwSections),

              // Example of other checkout sections
              Text('Shipping Address', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: ESizes.spaceBtwItems / 2),
              Container( // Placeholder for address details
                padding: const EdgeInsets.all(ESizes.md),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(ESizes.cardRadiusMd)
                ),
                child: const Text('123 Flutter Lane, Dev City, Code State, 98765'),
              ),
              const SizedBox(height: ESizes.spaceBtwSections),

              Text('Payment Method', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: ESizes.spaceBtwItems / 2),
              Container( // Placeholder for payment details
                padding: const EdgeInsets.all(ESizes.md),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(ESizes.cardRadiusMd)
                ),
                child: const Text('Visa **** **** **** 1234'),
              ),
              const SizedBox(height: ESizes.spaceBtwSections * 2),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Handle place order
                  },
                  child: const Text('Place Order'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
