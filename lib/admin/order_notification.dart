import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sql_commerc/admin/coutmOrderdetails.dart';
import 'package:sql_commerc/api_connection/api_connection.dart';
import 'package:sql_commerc/notification_servies.dart';
import 'package:sql_commerc/users/MODEL/confomBuyer.dart';

class OrderNotification extends StatefulWidget {
  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<OrderNotification> {
  List<Confombuyer> confombuer = [];
  int confombuyerBitnew = 0; // Stores the previous list length

  @override
  void initState() {
    super.initState();
    fetchCart(); // Fetch cart initially
  }

  Future<void> fetchCart() async {
    final response = await http.get(Uri.parse(API.importConformBuyer));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      int oldLength = confombuer.length; // Previous length before update

      setState(() {
        confombuer = data.map((item) => Confombuyer.fromJson(item)).toList();
      });

      int newLength = confombuer.length; // New length after update

      // Check if a new order is added
      if (newLength > oldLength) {
        // Send notification for the new order
        notification(newLength - oldLength); // Pass number of new orders
      }
    } else {
      throw Exception('Failed to load cart data');
    }
  }

  // Send notification for new orders
  notification(int newOrders) {
    for (int i = confombuer.length - newOrders; i < confombuer.length; i++) {
      NotificationServies().showNotification(
        title: "#${confombuer[confombuer.length].cartId.toString()}",
        body:
            "New order by ${confombuer[confombuer.length].buyerName}, for ${confombuer[confombuer.length].productName}, at ₹${confombuer[i].productPrice}",
      );
    }
    confombuyerBitnew = confombuer.length; // Update the new length
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Orders: ${confombuer.length}")),
      body: confombuer.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: confombuer.length,
              itemBuilder: (context, index) {
                return ListTile(
                  onTap: () {
                    Get.to(Coutmorderdetails(
                      confombuyer: confombuer[index],
                    ));
                  },
                  leading: Text(
                    "#${confombuer[index].cartId.toString()}",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  title: Text(confombuer[index].buyerName),
                  subtitle: Text("₹${confombuer[index].productPrice}"),
                  trailing: Text(confombuer[index].productName),
                );
              },
            ),
    );
  }
}
