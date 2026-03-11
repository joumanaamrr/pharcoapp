import 'package:flutter/foundation.dart';

class Product{
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;
  Product({
    required this.title,
    required this.id,
    required this.description,
    required this.price,
    required this.thumbnail
});
  factory Product.FromJson(Map<String,dynamic> json){
    return Product(
        title:json['title'],
        id:json['id'],
        description:json['description'],
        price:(json['price'] as num).toDouble(),
        thumbnail: json['thumbnail'] ?? 'https://via.placeholder.com/50',
    );
  }
}
