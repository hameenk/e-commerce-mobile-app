//import 'dart:convert';

class Product {
  final String name, image, description;
  final double price;

  Product(
      {required this.name,
      required this.image,
      required this.description,
      required this.price});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'],
      image: json['image'],
      description: json['description'],
      price: double.parse(json['price'].toString()),
    );
  }
}
