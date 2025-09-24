import 'package:ecommerce/common/widgets/images_text_widgets/vertical_image_text.dart';
import 'package:ecommerce/utils/constants/images_string.dart';
import 'package:flutter/cupertino.dart';

class EHomeWidget extends StatelessWidget {
  const EHomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 6,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          return EVerticalImageText(image: EImages.shoeIcon, title: 'Shoes');
        },
      ),
    );
  }
}
