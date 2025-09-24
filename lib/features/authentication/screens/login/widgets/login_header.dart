import 'package:ecommerce/common/common_widgets/login_signup/common_login_signUp_divider.dart';
import 'package:ecommerce/common/common_widgets/login_signup/login_footer.dart';
import 'package:ecommerce/features/authentication/screens/login/widgets/login_form.dart';
import 'package:ecommerce/utils/constants/images_string.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(
          height: 150,
          image: AssetImage(dark ? EImages.lightAppLogo : EImages.darkAppLogo),
        ),
        Text(
          ETexts.eLoginTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: ESizes.sm),
        Text(
          ETexts.eLoginSubTitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const LoginForm(),
        // Divider
        const LoginDivider(dark: true, textDivider: ETexts.eOR),
        const SizedBox(height: ESizes.spaceBtwSections),
        const LoginFooter(),
      ],
    );
  }
}
