import 'package:ecommerce/features/authentication/screens/signUp/verify_email.dart';
import 'package:ecommerce/features/authentication/screens/signUp/widgets/terms_and_condition.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';

class ESignUp extends StatelessWidget {
  const ESignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          // First Name and Last Name
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  expands: false,
                  decoration: InputDecoration(
                    labelText: ETexts.efirstName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
              const SizedBox(width: ESizes.spaceBtwInputFields),
              Expanded(
                child: TextFormField(
                  expands: false,
                  decoration: InputDecoration(
                    labelText: ETexts.elastName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: ESizes.spaceBtwInputFields),
          // Username
          TextFormField(
            expands: false,
            decoration: InputDecoration(
              labelText: ETexts.eusername,
              prefixIcon: Icon(Iconsax.user_edit),
            ),
          ),
          const SizedBox(height: ESizes.spaceBtwInputFields),
          // Email
          TextFormField(
            expands: false,
            decoration: InputDecoration(
              labelText: ETexts.eEmail,
              prefixIcon: Icon(Iconsax.direct),
            ),
          ),
          const SizedBox(height: ESizes.spaceBtwInputFields),
          // Phone Number
          TextFormField(
            expands: false,
            decoration: InputDecoration(
              labelText: ETexts.ePhoneNo,
              prefixIcon: Icon(Iconsax.call),
            ),
          ),
          const SizedBox(height: ESizes.spaceBtwInputFields),
          // Password
          TextFormField(
            obscureText: true,
            expands: false,
            decoration: InputDecoration(
              labelText: ETexts.ePassword,
              prefixIcon: Icon(Iconsax.user),
              suffixIcon: IconButton(
                icon: Icon(Iconsax.eye_slash),
                onPressed: () {},
              ),
            ),
          ),
          const SizedBox(height: ESizes.spaceBtwInputFields),
          // Terms and Condition checkbox
          TermsAndCondition(),
          const SizedBox(height: ESizes.spaceBtwSections),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Get.to(() => const VerifyEmailScreen()),
              child: Text(ETexts.eSignUpButton),
            ),
          ),
        ],
      ),
    );
  }
}
