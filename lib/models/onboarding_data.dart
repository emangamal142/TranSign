import 'package:flutter/material.dart';

class OnboardingData {
  final String image;
  final String title;
  final String? description;
  final List<Color> gradientColors;

  OnboardingData({
    required this.image,
    required this.title,
    this.description,
    required this.gradientColors,
  });
}

List<OnboardingData> onboardingData = [
  // OnboardingData(
  //   image: "assets/images/page_1_onB.png",
  //   title: "Find Your Next\nFavorite Movie Here",
  //   description:
  //       "Get access to a huge library of movies\nto suit all tastes. You will surely like it.",
  //   gradientColors: [
  //     ColorPallete.colorBlack,
  //     ColorPallete.colorBlack.withValues(alpha: 0.9),
  //     ColorPallete.colorBlack.withValues(alpha: 0.5),
  //     ColorPallete.colorBlack.withValues(alpha: 0.0),
  //   ],
  // ),
  OnboardingData(
    image: "assets/images/page_1_onB.png",
    title: "Understand Sign Language Easily",
    description:
        "Learn how to understand sign language\nthrough simple tools and real-time\ntranslation.",
    gradientColors: [
      // ColorPallete.colorGradientDarkBlue,
      // ColorPallete.colorGradientDarkBlue.withValues(alpha: 0.0),
    ],
  ),
  OnboardingData(
    image: "assets/images/page_2_onB.png",
    title: "Communicate Without Barriers",
    description:
        "Break communication barriers and\nconnect with people using sign language\neffortlessly.",
    gradientColors: [
      // ColorPallete.colorGradientDarkRed,
      // ColorPallete.colorGradientDarkRed.withValues(alpha: 0.0),
    ],
  ),
  OnboardingData(
    image: "assets/images/page_3_onB.png",
    title: "Real-Time Translation",
    description:
        "Convert speech into sign language\ninstantly and make conversations\nsmoother than ever.",
    gradientColors: [
      // ColorPallete.colorGradientDarkPurple,
      // ColorPallete.colorGradientDarkPurple.withValues(alpha: 0.0),
    ],
  ),
  OnboardingData(
    image: "assets/images/page_4_onB.png",
    title: "Learn and Practice",
    description:
        "Improve your sign language skills\nthrough practice and interactive\nfeatures.",
    gradientColors: [
      // ColorPallete.colorGradientDeepRed,
      // ColorPallete.colorGradientDeepRed.withValues(alpha: 0.0),
    ],
  ),
  OnboardingData(
    image: "assets/images/page_5_onB.png",
    title: "Start Your Journey Now",
    gradientColors: [
      // ColorPallete.colorGradientDarkGrey,
      // ColorPallete.colorGradientDarkGrey.withValues(alpha: 0.0),
    ],
  ),
];
