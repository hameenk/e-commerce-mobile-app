import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sql_commerc/api_connection/api_connection.dart';
import 'package:sql_commerc/myservies/appwidget.dart';
import 'package:sql_commerc/users/MODEL/prodact.dart';
//import 'package:sql_commerc/users/fragments/prodact_details.dart';

class ProductItem extends StatefulWidget {
  const ProductItem({super.key});

  @override
  State<ProductItem> createState() => _ProductItemState();

  void setState(Null Function() param0) {}
}

class _ProductItemState extends State<ProductItem> {
  List<Product> products = [];

  Future<void> fetchProducts() async {
    final response = await http.get(Uri.parse(API.productoutput));
    if (response.statusCode == 200) {
      print(response.body); // Print the response body
      try {
        List jsonResponse = json.decode(response.body);
        setState(() {
          products =
              jsonResponse.map((data) => Product.fromJson(data)).toList();
        });
      } catch (e) {
        print("Error parsing JSON: $e");
      }
    } else {
      print("Failed to load products: ${response.statusCode}");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Item"),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          var product = products[index];
          var mrps = product.price + (product.price / 2);

          return Dismissible(
            key: Key(product.name.toString()), // Unique key for each item
            direction: DismissDirection.endToStart, // Slide from right to left
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (direction) {
              // Perform delete action
              setState(() {
                products.removeAt(index);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${product.name} deleted')),
              );
            },
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(0),
                child: Image.network(
                  "${API.hostconnect}/prodact_item/${product.image}",
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                product.name,
                style: AppWidget.simeboldTestferildStyle(),
              ),
              subtitle: Text(
                product.description,
                style: AppWidget.lightTestferildStyle(),
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "\$${product.price}",
                    style: AppWidget.simeboldTestferildStyle(),
                  ),
                  Text(
                    "\$$mrps",
                    style: const TextStyle(
                      fontSize: 12,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: Color.fromARGB(255, 109, 107, 107),
                      decorationThickness: 1.5,
                    ),
                  ),
                ],
              ),
              onTap: () {
                // Navigate to the details screen
              },
            ),
          );
        },
      ),
    );
  }
}
