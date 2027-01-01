// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class OfferModel extends Equatable {
  final String discount;
  final String title;
  final String description;

  const OfferModel({
    required this.discount,
    required this.title,
    required this.description,
  });

  @override
  List<Object> get props => [discount, title, description];
}
