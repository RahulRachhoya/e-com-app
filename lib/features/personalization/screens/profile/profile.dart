import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/common/widgets/images/e_circular_image.dart';
import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/features/personalization/screens/profile/widgets/e_profile_menu.dart';
import 'package:ecommerce/utils/constants/images_string.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EAppbar(
        showBackArrow: true,
        title: Text(
          'Profile',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      // Body
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ESizes.defaultSpace),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  ECircularImage(
                    image: EImages.profileImage,
                    width: 80,
                    height: 80,
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text('Change Profile Picture'),
                  ),
                ],
              ),
            ),

            // Details
            SizedBox(height: ESizes.spaceBtwSections / 2),
            Divider(),
            SizedBox(height: ESizes.spaceBtwItems),

            // Heading Profile Information
            ESectionHeading(
              title: 'Profile Information',
              showActionButton: false,
            ),
            SizedBox(height: ESizes.spaceBtwItems),
            EProfileMenu(title: 'Name', value: 'Coding with R', onTap: () {}),
            EProfileMenu(
              title: 'Username',
              value: 'coding_with_r',
              onTap: () {},
            ),

            SizedBox(height: ESizes.spaceBtwItems),
            Divider(),
            SizedBox(height: ESizes.spaceBtwItems),

            // Heading Personal Information
            ESectionHeading(
              title: 'Personal Information',
              showActionButton: false,
            ),
            SizedBox(height: ESizes.spaceBtwItems),

            EProfileMenu(
              title: 'User ID',
              value: '45690',
              icon: Iconsax.copy,
              onTap: () {},
            ),
            EProfileMenu(
              title: 'Email',
              value: 'codingwithr@gmail.com',
              onTap: () {},
            ),
            EProfileMenu(
              title: 'Phone Number',
              value: '+234 816 789 0000',
              onTap: () {},
            ),
            EProfileMenu(title: 'Gender', value: 'Male', onTap: () {}),
            EProfileMenu(
              title: 'Date of Birth',
              value: '01 January, 2000',
              onTap: () {},
            ),
            Divider(),
            SizedBox(height: ESizes.spaceBtwItems),

            Center(
              child: TextButton(
                onPressed: () {},
                child: Text(
                  'Close Account',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
