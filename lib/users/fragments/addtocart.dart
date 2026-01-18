//import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sql_commerc/api_connection/api_connection.dart';
//import 'package:sql_commerc/myservies/appwidget.dart';
//import 'package:sql_commerc/users/fragments/checkoutpage.dart';
//import 'package:sql_commerc/cart_helper.dart';
//import 'package:sql_commerc/users/fragments/checkoutpage.dart';
import 'package:sql_commerc/users/userPreferances/addtocartprferance.dart';

class AddToCartPage extends StatefulWidget {
  @override
  _AddToCartPageState createState() => _AddToCartPageState();
}

class _AddToCartPageState extends State<AddToCartPage> {
  List<Map<String, dynamic>> cartItems = [];

  @override
  void initState() {
    super.initState();
    loadCart();
  }

  Future<void> loadCart() async {
    List<Map<String, dynamic>> items = await CartHelper.getCartItems();
    setState(() {
      cartItems = items;
    });
  }

  Future<void> removeItem(String productName) async {
    CartHelper cartHelper = CartHelper();
    await cartHelper.removeItemFromCart(productName);
    loadCart(); // Refresh the UI
    Get.snackbar("Removed", "Item removed from cart",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white);
  }

  bool _isTappeda = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("ADD TO CART")),
      body: cartItems.isEmpty
          ? Center(child: Text("No items in cart"))
          : ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                var item = cartItems[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    leading: Image.network(
                      "${API.hostconnect}/prodact_item/${item['image']}",
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(item['name']),
                    subtitle: Text("Price: \$${item['price']}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Qty: ${item['quantity']}"),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => removeItem(item['name']),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: cartItems.isEmpty
          ? SizedBox.shrink()
          : Container(
              color: Color.fromARGB(255, 255, 255, 255),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text(
                      "Total: 1000",
                      style: TextStyle(
                        color: const Color.fromARGB(255, 0, 0, 0),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        // if (_cod == true) {
                        //   uploadAd();
                        // } else {
                        //   print("online payment");
                        // }
                      },
                      onTapDown: (_) {
                        // Trigger when the button is pressed
                        setState(() {
                          _isTappeda = true;
                        });
                      },
                      onTapUp: (_) {
                        // Trigger when the button is released
                        setState(() {
                          _isTappeda = false;
                        });
                      },
                      onTapCancel: () {
                        // Trigger if the tap gesture is canceled
                        setState(() {
                          _isTappeda = false;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            color: _isTappeda
                                ? const Color.fromARGB(255, 194, 126, 0)
                                : const Color.fromARGB(255, 224, 149, 1),
                            borderRadius: BorderRadius.circular(8)),
                        child: const Padding(
                          padding: EdgeInsets.all(13.0),
                          child: Row(
                            children: [
                              Text(
                                "Order Now",
                                style: TextStyle(
                                    color: Color.fromARGB(255, 0, 0, 0),
                                    fontSize: 18.0,
                                    fontFamily: 'Poppins'),
                              ),
                              SizedBox(
                                width: 8,
                              ),
                              Icon(
                                Icons.shopping_cart,
                                color: Color.fromARGB(255, 0, 0, 0),
                              )
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
    );
  }
}
