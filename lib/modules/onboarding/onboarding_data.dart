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

final List<OnboardingData> onboardingData = [
  OnboardingData(
    image: 'assets/images/transign_splash_v3.png',
  title: 'TranSign',
 description: 'Bridging Communication Between Deaf and Hearing Communities',
    gradientColors: [
      Colors.black.withOpacity(0.9),
      Colors.black.withOpacity(0.4),
      Colors.transparent,
      Colors.transparent,
    ],
  ),
  OnboardingData(
    image: 'assets/images/page_2_onB.png',
    title: 'Learn Sign Language',
    description: 'Explore the alphabet and common words',
    gradientColors: [
      Colors.black.withOpacity(0.9),
      Colors.black.withOpacity(0.4),
      Colors.transparent,
      Colors.transparent,
    ],
  ),
  OnboardingData(
    image: 'assets/images/page_3_onB.png',
    title: 'Practice Mode',
    description: 'Test your skills with interactive quizzes',
    gradientColors: [
      Colors.black.withOpacity(0.9),
      Colors.black.withOpacity(0.4),
      Colors.transparent,
      Colors.transparent,
    ],
  ),
  OnboardingData(
    image: 'assets/images/page_4_onB.png',
    title: 'Camera Translation',
    description: 'Translate gestures in real time using AI',
    gradientColors: [
      Colors.black.withOpacity(0.9),
      Colors.black.withOpacity(0.4),
      Colors.transparent,
      Colors.transparent,
    ],
  ),
  OnboardingData(
    image: 'assets/images/page_5_onB.png',
    title: 'Get Started!',
    description: 'Join TranSign and break communication barriers',
    gradientColors: [
      Colors.black.withOpacity(0.9),
      Colors.black.withOpacity(0.4),
      Colors.transparent,
      Colors.transparent,
    ],
  ),
];