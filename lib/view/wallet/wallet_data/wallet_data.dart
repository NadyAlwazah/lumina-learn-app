import 'package:lumina/view/wallet/wallet_model/wallet_model.dart';
import 'package:lumina/core/constants/app_images.dart';

class TransactionsData {
  // not final 
  static const List<TransactionModel> transactions = [
    TransactionModel(
      id: '1',
      title: 'Build Personal Branding',
      category: 'Web Design',
      imageUrl: AppImages.personalBranding,
      price: 28.00,
      paymentStatus: 'Paid',
      gradientStart: 0xFFFFFFFF,
      gradientEnd: 0xFFD7F9E9,
    ),
    TransactionModel(
      id: '2',
      title: 'Mastering Blender 3D',
      category: 'UI/UX Design',
      imageUrl: AppImages.masteringBlender,
      price: 37.00,
      paymentStatus: 'Paid',
      gradientStart: 0xFFFFFFFF,
      gradientEnd: 0xFFDFF0FF,
    ),
    TransactionModel(
      id: '3',
      title: 'Full Stack Web Development',
      category: 'Web Development',
      imageUrl: AppImages.fullStackWeb,
      price: 55.00,
      paymentStatus: 'Paid',
      gradientStart: 0xFFFFFFFF,
      gradientEnd: 0xFFE8FCD9,
    ),
    TransactionModel(
      id: '4',
      title: 'Complete UI Designer',
      category: 'Product Design',
      imageUrl: AppImages.completeUiDesigner,
      price: 42.00,
      paymentStatus: 'Paid',
      gradientStart: 0xFFFFFFFF,
      gradientEnd: 0xFFD5F5FA,
    ),
    TransactionModel(
      id: '5',
      title: 'Sharing Work with Team',
      category: 'Team Collaboration',
      imageUrl: AppImages.sharingWork,
      price: 29.00,
      paymentStatus: 'Paid',
      gradientStart: 0xFFFFFFFF,
      gradientEnd: 0xFFD7F9E9,
    ),
  ];
}