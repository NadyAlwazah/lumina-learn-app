import 'package:lumina/view/onboarding/onboarding_models/onboarding_model.dart';

abstract final class OnBoardingConstants {
  static const _images = 'assets/images/';

  static const skip = 'Skip';
  static const next = 'Next';
  static const getStarted = 'Get Started';

  static const pages = [
    OnBoardingModel(
      image: '${_images}onboarding_online_learning.png',
      title: 'Online Learning',
      subtitle:
          'We provide live online classes and pre-recorded\n'
          'lectures taught by industry mentors.',
    ),
    OnBoardingModel(
      image: '${_images}onboarding_learn_anytime.png',
      title: 'Learn Anytime',
      subtitle:
          'Bookmark and save lectures for future study,\n'
          'offline or on the go.',
    ),
    OnBoardingModel(
      image: '${_images}onboarding_certificate.png',
      title: 'Get Online Certificate',
      subtitle:
          'Analyse your scores, track your milestones, and\n'
          'earn verified certificates.',
    ),
  ];
}
