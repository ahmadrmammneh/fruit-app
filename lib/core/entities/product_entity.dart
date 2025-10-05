import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:myapp/core/entities/review_entity.dart';

class ProductEntity extends Equatable {
  final String name;
  final String code;
  final num price;
  final String description;
  final File image;
  String? imageUrl;
  final bool isFeatured;
  final int expirationMonths;
  final bool isOrganic;
  final int numberOfCalories;
  final int unitAmount;
  final num avgRating = 0;
  final num ratingCount = 0;
  final List<ReviewEntity> reviews;

  ProductEntity({
    required this.name,
    required this.code,
    required this.price,
    required this.description,
    required this.image,
    this.imageUrl,
    this.isOrganic = false,
    required this.reviews,
    required this.unitAmount,
    required this.numberOfCalories,
    required this.isFeatured,
    required this.expirationMonths,
  });

  @override
  List<Object?> get props => [code];
}
