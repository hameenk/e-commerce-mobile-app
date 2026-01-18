//import 'dart:convert';

class Searchbar {
  final String searhtext;

  Searchbar({required this.searhtext});

  factory Searchbar.fromJson(Map<String, dynamic> json) {
    return Searchbar(
      searhtext: json['searhtext'] as String,
    );
  }
}
