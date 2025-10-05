import 'dart:io';

import 'package:myapp/core/entities/product_entity.dart';
import 'package:myapp/core/helper_functions/get_avg_rating.dart';
import 'package:myapp/core/models/review_model.dart';

class ProductModel {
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
  final num sellingCount;
  final num avgRating;
  final num ratingCount = 0;
  final List<ReviewModel> reviews;

  ProductModel({
    required this.name,
    required this.code,
    required this.price,
    required this.reviews,
    required this.description,
    required this.image,
    this.imageUrl,
    required this.sellingCount,
    required this.avgRating,
    required this.isFeatured,
    required this.expirationMonths,
    required this.unitAmount,
    required this.numberOfCalories,
    required this.isOrganic,
  });
  factory ProductModel.fromjson(Map<String, dynamic> json) {
    num parseNum(dynamic value) {
      if (value is String) return num.parse(value);
      if (value is int || value is double) return value;
      return 0;
    }

    int parseInt(dynamic value) {
      if (value is String) return int.parse(value);
      if (value is int) return value;
      return 0;
    }

    return ProductModel(
      avgRating: getAvgRating(
        json['reviews'] != null
            ? List<ReviewModel>.from(
                json['reviews'].map((e) => ReviewModel.fromJson(e)),
              )
            : [],
      ),
      name: json['name'] ?? '',
      code: json['code'] ?? '',
      price: parseNum(json['price']),
      description: json['description'] ?? '',
      image: File(''),
      imageUrl: json['imageUrl'],
      isFeatured: json['isFeatured'] ?? false,
      expirationMonths: parseInt(json['expirationMonths']),
      isOrganic: json['isOrganic'] ?? false,
      numberOfCalories: parseInt(json['numberOfCalories']),
      unitAmount: parseInt(json['unitAmount']),
      sellingCount: parseNum(json['sellingCount']),
      reviews: json['reviews'] != null
          ? List<ReviewModel>.from(
              json['reviews'].map((e) => ReviewModel.fromJson(e)),
            )
          : [],
    );
  }
  ProductEntity toEntity() {
    return ProductEntity(
      name: name,
      code: code,
      price: price,
      description: description,
      imageUrl: imageUrl,
      isFeatured: isFeatured,
      expirationMonths: expirationMonths,
      isOrganic: isOrganic,
      numberOfCalories: numberOfCalories,
      unitAmount: unitAmount,
      image: image,
      reviews: reviews.map((e) => e.toEntity()).toList(),
    );
  }

  tojson() {
    return {
      'name': name,
      'code': code,
      'price': price,
      'description': description,
      'imageUrl': imageUrl,
      'isFeatured': isFeatured,
      'expirationMonths': expirationMonths,
      'isOrganic': isOrganic,
      'numberOfCalories': numberOfCalories,
      'unitAmount': unitAmount,
      'sellingCount': sellingCount,
      'reviews': reviews.map((e) => e.tojson()).toList(),
    };
  }
}
