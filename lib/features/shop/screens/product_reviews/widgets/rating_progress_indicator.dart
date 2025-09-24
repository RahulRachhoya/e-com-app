import 'package:ecommerce/features/shop/screens/product_reviews/widgets/progress_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EOverallProductRating extends StatelessWidget {
  const EOverallProductRating({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Text('4.8', style: Theme.of(context).textTheme.displayLarge),
        ),
        Expanded(
          flex: 7,
          child: Column(
            children: [
              const ERatingProgressIndicator(text: '5', value: 1.0),
              const ERatingProgressIndicator(text: '4', value: 0.8),
              const ERatingProgressIndicator(text: '3', value: 0.5),
              const ERatingProgressIndicator(text: '2', value: 0.2),
              const ERatingProgressIndicator(text: '1', value: 0.0),
            ],
          ),
        ),
      ],
    );
  }
}
