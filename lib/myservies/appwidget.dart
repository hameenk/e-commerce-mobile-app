import 'package:flutter/material.dart';

class AppWidget {
  static TextStyle boldTestferildStyle() {
    return const TextStyle(
        color: Colors.black,
        fontSize: 25.0,
        fontWeight: FontWeight.bold,
        fontFamily: ' poppins');
  }

  static TextStyle heardlineTestferildStyle() {
    return const TextStyle(
        color: Colors.black,
        fontSize: 22.0,
        fontWeight: FontWeight.bold,
        fontFamily: 'Poppins');
  }

  static TextStyle lightTestferildStyle() {
    return const TextStyle(
        color: Color.fromARGB(255, 134, 132, 132),
        fontSize: 16.0,
        fontWeight: FontWeight.w500,
        fontFamily: 'Poppins');
  }

  static TextStyle simeboldTestferildStyle() {
    return const TextStyle(
        color: Colors.black,
        fontSize: 18.0,
        fontWeight: FontWeight.bold,
        fontFamily: 'Poppins');
  }
}
