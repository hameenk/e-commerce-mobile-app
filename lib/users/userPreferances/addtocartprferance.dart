import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sql_commerc/users/MODEL/prodact.dart';
//import 'package:sql_commerc/users/MODEL/product.dart';

class CartHelper {
  static const String cartKey = "cart_items";

  // Save item to cart
  static Future<void> addToCart(Product product, int quantity) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> cart = prefs.getStringList(cartKey) ?? [];

    // Convert product to JSON and add it to the list
    Map<String, dynamic> cartItem = {
      "name": product.name,
      "image": product.image,
      "description": product.description,
      "price": product.price,
      "quantity": quantity
    };

    cart.add(jsonEncode(cartItem));
    await prefs.setStringList(cartKey, cart);
  }

  // Get all cart items
  static Future<List<Map<String, dynamic>>> getCartItems() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> cart = prefs.getStringList(cartKey) ?? [];

    return cart
        .map((item) => jsonDecode(item) as Map<String, dynamic>)
        .toList();
  }

  // Clear cart
  static Future<void> clearCart() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(cartKey);
  }

  Future<void> removeItemFromCart(String productName) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    List<String> cart = prefs.getStringList(cartKey) ?? [];

    // Convert JSON strings to List of Maps
    List<Map<String, dynamic>> cartItems =
        cart.map((item) => jsonDecode(item) as Map<String, dynamic>).toList();

    // Remove the first matching item (assumes product names are unique)
    cartItems.removeWhere((item) => item["name"] == productName);

    // Convert back to JSON strings and save
    List<String> updatedCart =
        cartItems.map((item) => jsonEncode(item)).toList();
    await prefs.setStringList(cartKey, updatedCart);
  }
}
