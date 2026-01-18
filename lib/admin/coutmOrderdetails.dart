import 'package:flutter/material.dart';
//import 'package:get/utils.dart';
import 'package:sql_commerc/users/MODEL/confomBuyer.dart';

class Coutmorderdetails extends StatefulWidget {
  final Confombuyer confombuyer;
  const Coutmorderdetails({required this.confombuyer});

  @override
  State<Coutmorderdetails> createState() => _CoutmorderdetailsState();
}

class _CoutmorderdetailsState extends State<Coutmorderdetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "#${widget.confombuyer.cartId.toString()}",
          style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.w900,
              color: const Color.fromARGB(255, 49, 37, 74)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 240, 238, 221)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        widget.confombuyer.productImage.isEmpty
                            ? Icon(Icons.image_not_supported)
                            : Image.network(
                                widget.confombuyer.productImage,
                                width: 400,
                                height: 400,
                                fit: BoxFit.fill,
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(
                                    Icons.broken_image,
                                    size: 100,
                                    color: Colors.grey,
                                  );
                                },
                              ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "Product name : ",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    widget.confombuyer.productName,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  Text(
                                    "Product name : ",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(widget.confombuyer.productPrice
                                      .toString()),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Text(
              "Customer address",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            userInfoItemProfile(
              "Buyer name",
              Icons.person,
              widget.confombuyer.buyerName,
            ),
            userInfoItemProfile(
              "phone numbeer",
              Icons.call,
              widget.confombuyer.phoneNumber,
            ),
            userInfoItemProfile(
              "Address",
              Icons.details,
              widget.confombuyer.address,
            ),
            Row(
              children: [
                userInfoItemProfile(
                  "Pincode",
                  Icons.pin,
                  widget.confombuyer.pincode,
                ),
                SizedBox(width: 12),
                userInfoItemProfile(
                  "states",
                  Icons.star,
                  widget.confombuyer.state,
                ),
              ],
            ),
            Row(
              children: [
                userInfoItemProfile(
                  "City",
                  Icons.location_city,
                  widget.confombuyer.city,
                ),
                SizedBox(width: 12),
                userInfoItemProfile(
                  "place",
                  Icons.place,
                  widget.confombuyer.place,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget userInfoItemProfile(dynamic herder, IconData iconData, String userData) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        herder,
        style: TextStyle(
            fontSize: 18,
            color: const Color.fromARGB(255, 105, 108, 108),
            fontWeight: FontWeight.bold),
      ),
      SizedBox(
        height: 1,
      ),
      Padding(
        padding: EdgeInsets.all(4),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color.fromARGB(255, 220, 219, 219),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
          child: Row(
            children: [
              Icon(
                iconData,
                size: 30,
                color: Colors.black,
              ),
              SizedBox(
                width: 10,
              ),
              Text(
                userData,
                style: const TextStyle(
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
