import 'package:equatable/equatable.dart';

class TransactionModel extends Equatable {
  final String id;
  final String title;
  final String category;
  final String imageUrl;
  final double price;
  final String paymentStatus;
  final int gradientStart;
  final int gradientEnd;

  const TransactionModel({
    required this.id,
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.price,
    required this.paymentStatus,
    required this.gradientStart,
    required this.gradientEnd,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'].toString(),
      title: json['title'] as String? ?? '',
      category: json['category'] as String? ?? '',
      imageUrl: json['image_url'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      paymentStatus: json['payment_status'] as String? ?? '',
      gradientStart: json['gradient_start'] ?? 0xFFFFFFFF,
      gradientEnd: json['gradient_end'] ?? 0xFFFFFFFF,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'image_url': imageUrl,
        'price': price,
        'payment_status': paymentStatus,
        'gradient_start': gradientStart,
        'gradient_end': gradientEnd,
      };

  @override
  List<Object?> get props => [
        id,
        title,
        category,
        imageUrl,
        price,
        paymentStatus,
        gradientStart,
        gradientEnd,
      ];
}