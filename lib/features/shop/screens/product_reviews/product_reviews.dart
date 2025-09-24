import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/common/widgets/product/rating/rating_indicator.dart';
import 'package:ecommerce/features/shop/screens/product_reviews/widgets/rating_progress_indicator.dart';
import 'package:ecommerce/features/shop/screens/product_reviews/widgets/user_review_card.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class ProductReviewsScreen extends StatelessWidget {
  const ProductReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar
      appBar: EAppbar(title: Text('Reviews and Ratings'), showBackArrow: true),

      // Body
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ESizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rating and Reviews are verified and are from people who use the same type of device that you use',
            ),
            SizedBox(height: ESizes.spaceBtwItems),

            // Overall Product Rating
            const EOverallProductRating(),
            const ERatingBarIndicator(rating: 2.8),
            Text('12,611', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: ESizes.spaceBtwSections),

            // User Reviews
            EUserReviewCard(),
            EUserReviewCard(),
            EUserReviewCard(),
          ],
        ),
      ),
    );
  }
}
