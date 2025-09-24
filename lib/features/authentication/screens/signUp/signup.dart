import 'package:ecommerce/common/common_widgets/login_signup/common_login_signUp_divider.dart';
import 'package:ecommerce/common/common_widgets/login_signup/login_footer.dart';
import 'package:ecommerce/features/authentication/screens/signUp/widgets/signUp.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ESizes.defaultSpace),
          child: Column(
            children: [
              // Title
              Text(
                ETexts.eSignUpTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: ESizes.spaceBtwSections),

              // Form
              ESignUp(),
              const SizedBox(height: ESizes.spaceBtwSections),

              // Divider
              const LoginDivider(dark: false, textDivider: ETexts.eSignUpWith),

              const SizedBox(height: ESizes.spaceBtwItems),

              // Social Buttons
              const LoginFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
