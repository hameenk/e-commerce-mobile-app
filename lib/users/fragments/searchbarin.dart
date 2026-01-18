import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:http/http.dart' as http;
import 'package:sql_commerc/api_connection/api_connection.dart';
import 'dart:convert';

import 'package:sql_commerc/users/MODEL/prodact.dart';
import 'package:sql_commerc/users/fragments/prodact_details.dart';
//import 'product_model.dart';

class ProductSearchScreen extends StatefulWidget {
  final String serchtext;

  ProductSearchScreen({required this.serchtext});

  @override
  _ProductSearchScreenState createState() => _ProductSearchScreenState();
}

class _ProductSearchScreenState extends State<ProductSearchScreen> {
  List<Product> products = [];
  TextEditingController searchController = TextEditingController();
  String baseUrl = API.searchbar; // "http://

  // Fetch Products from Database
  Future<void> fetchProducts(String query) async {
    final response = await http.get(Uri.parse('$baseUrl?query=$query'));

    if (response.statusCode == 200) {
      print("Response: ${response.body}"); // Debug the response
      List<dynamic> data = json.decode(response.body);
      setState(() {
        products = data.map((json) => Product.fromJson(json)).toList();
      });
    } else {
      print("Failed to load products: ${response.statusCode}");
      throw Exception("Failed to load products");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchProducts(""); // Load all products initially
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
          ),
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Icon(
              Icons.arrow_back_ios_new_outlined,
              color: Colors.black,
            ),
          ),
          // Search Bar
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SearchBar(
              leading: Icon(
                Icons.search,
                color: Colors.black,
              ),
              hintText: "Search for products...",
              controller: searchController,
              onChanged: (value) {
                fetchProducts(value);
              },
              // InputDecoration(
              //   hintText: "Search products...",
              //   prefixIcon: Icon(Icons.search),
              //   border: OutlineInputBorder(
              //     borderRadius: BorderRadius.circular(25),
              //   ),
              // ),
            ),
          ),
          // Product List
          Expanded(
            child: products.isEmpty
                ? Center(child: Text("No products found"))
                : ListView.builder(
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          // Handle product tap
                          // For example, navigate to product details page

                          Get.to(() => Details(product: products[index]));
                        },
                        child: ListTile(
                          leading: Image.network(
                            "${API.hostconnect}/prodact_item/${products[index].image}",
                            width: 50,
                          ),
                          title: Text(products[index].name),
                          subtitle:
                              Text("₹ ${products[index].price.toString()}"),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
