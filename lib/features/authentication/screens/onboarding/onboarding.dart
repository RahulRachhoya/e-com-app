import 'package:ecommerce/features/authentication/screens/onboarding/widgets/onboarding_dot_navigation.dart';
import 'package:ecommerce/features/authentication/screens/onboarding/widgets/onboarding_next_button.dart';
import 'package:ecommerce/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:ecommerce/features/authentication/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:ecommerce/utils/constants/images_string.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/onboarding_controllers.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final controller = Get.put(OnboardingController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Horizontal Scrollable Page
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              OnBoardingPage(
                image: EImages.onboardingImage1,
                title: ETexts.eOnBoardingTitle1,
                subTitle: ETexts.eOnBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: EImages.onboardingImage2,
                title: ETexts.eOnBoardingTitle2,
                subTitle: ETexts.eOnBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: EImages.onboardingImage3,
                title: ETexts.eOnBoardingTitle3,
                subTitle: ETexts.eOnBoardingSubTitle3,
              ),
            ],
          ),

          // Skip Button
          OnBoardingSkip(),

          // Dot Navigation Smooth Page Indicator
          OnBoardDotNavigation(),

          // Circular Button
          OnBoardingNextButton(),
        ],
      ),
    );
  }
}
