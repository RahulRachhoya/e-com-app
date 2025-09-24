import 'package:ecommerce/common/widgets/images/e_circular_image.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/images_string.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EUserProfileTile extends StatelessWidget {
  const EUserProfileTile({super.key, required this.onPressed});

  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ECircularImage(
        image: EImages.profileImage,
        width: 50,
        height: 50,
        padding: 0,
      ),
      title: Text(
        'Code with R',
        style: Theme.of(
          context,
        ).textTheme.headlineMedium!.apply(color: EColors.white),
      ),
      subtitle: Text(
        'codewithr@gmail.com',
        style: Theme.of(
          context,
        ).textTheme.bodyMedium!.apply(color: EColors.white),
      ),
      trailing: IconButton(
        onPressed: onPressed,
        icon: Icon(Iconsax.edit, color: EColors.white),
      ),
    );
  }
}
