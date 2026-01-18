//import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sql_commerc/api_connection/api_connection.dart';
//import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:sql_commerc/myservies/appwidget.dart';
import 'package:sql_commerc/notification_servies.dart';
import 'package:sql_commerc/users/MODEL/prodact.dart';

class checkoutpage extends StatefulWidget {
  final Product product;
  checkoutpage({required this.product});

  @override
  _checkoutpageState createState() => _checkoutpageState();
}

class _checkoutpageState extends State<checkoutpage> {
  bool _cod = false;
  bool _online = true;
  final _fromkey = GlobalKey<FormState>();
  var buyernamecontroller = TextEditingController();
  var phonenumbercontroller = TextEditingController();
  var buyeraddresscontroller = TextEditingController();
  var buyerPlasceController = TextEditingController();
  var buyerPincodeController = TextEditingController();
  var buyerStateController = TextEditingController();
  var buyerCityController = TextEditingController();
  var paymentMethod = ""; // To store selected payment method

  // void _checkCod() {
  //   if (_cod == true) {
  //     _online = false;
  //   } else {
  //     _cod = false;
  //   }
  // }

  // void _checkonlinepay() {
  //   if (_online == true) {
  //     _cod = false;
  //   } else {
  //     _online = false;
  //   }
  // }

  //String _paymentMethod = ""; // To store selected payment method

  void _updatePaymentMethod() {
    if (_cod) {
      paymentMethod = "Cash on Delivery";
    } else if (_online) {
      paymentMethod = "Online Payment";
    }
  }

  // Future<void> addToCart() async {
  //   _updatePaymentMethod();

  //   final response = await http.post(
  //     Uri.parse(API.contormbuyerCumber),
  //     body: {
  //       'product_name': widget.product.name,
  //       'product_price': widget.product.price.toString(),
  //       //'product_description': widget.product.description,
  //       'product_image': widget.product.image,
  //       'buyer_name': buyernamecontroller.text,
  //       'phone_number': phonenumbercontroller.text,
  //       'address': buyeraddresscontroller.text,
  //       'place': buyerPlasceController.text,
  //       'pincode': buyerPincodeController.text,
  //       'state': buyerStateController.text,
  //       'city': buyerCityController.text,
  //       'payment_method': paymentMethod,
  //     },
  //   );

  //   if (response.statusCode == 200) {
  //     var jsonResponse = json.decode(response.body);
  //     if (jsonResponse['status'] == 'success') {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text(jsonResponse['message'])),
  //       );
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text(jsonResponse['message'])),
  //       );
  //     }
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text('Failed to add product to cart')),
  //     );
  //   }
  // }
  Future uploadAd() async {
    var uri = Uri.parse(
        API.contormbuyerCumber); // Change IP if testing on a real device

    var request = http.MultipartRequest("POST", uri);

    request.fields["product_name"] = widget.product.name;
    request.fields["product_price"] = widget.product.price.toString();
    //request.fields["product_description"] = widget.product.description;
    request.fields["product_image"] = widget.product.image;
    request.fields["buyer_name"] = buyernamecontroller.text;
    request.fields["phone_number"] = phonenumbercontroller.text;
    request.fields["address"] = buyeraddresscontroller.text;
    request.fields["place"] = buyerPlasceController.text;
    request.fields["pincode"] = buyerPincodeController.text;
    request.fields["state"] = buyerStateController.text;
    request.fields["city"] = buyerCityController.text;
    request.fields["payment_method"] = paymentMethod;

    var response = await request.send();

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Ad uploadedas successfully"),
        ),
      );
      setState(() {
        buyerCityController.clear();
        buyerStateController.clear();
        buyerPincodeController.clear();
        buyerPlasceController.clear();
        buyeraddresscontroller.clear();
        phonenumbercontroller.clear();
        buyernamecontroller.clear();
      });
      NotificationServies().showNotification(
        title: "Order Placed",
        body:
            "Dear ${buyernamecontroller.text}, your order IS ${widget.product.name}has been placed successfully",
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Failed to upload ad"),
      ));
    }
  }

  String limitWords(String text, int wordLimit) {
    List<String> words = text.split(' ');
    if (words.length > wordLimit) {
      return words.take(wordLimit).join(' ') + '...'; // Adds "..." at the end
    }
    return text;
  }

  bool _isTappeda = false;
  int shinpingdelivery = 100;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 180, 182, 184),
        title: Text(
          "Check Out",
          style: TextStyle(
            color: const Color.fromARGB(255, 255, 255, 255),
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Color.fromARGB(255, 229, 234, 238),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: _fromkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //CARD.
                  Material(
                    borderRadius: BorderRadius.circular(7),
                    elevation: 5,
                    child: Container(
                      //width: MediaQuery.of(context).size.width,
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        //crossAxisAlignment: CrossAxisAlignment.start,
                        //mainAxisSize: MainAxisSize.min,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.product.name,
                                style: AppWidget.simeboldTestferildStyle(),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Text(
                                limitWords(widget.product.description, 7),
                                maxLines: 2, // Allows only 2 lines
                                overflow: TextOverflow.ellipsis,
                                style: AppWidget.lightTestferildStyle(),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Row(
                                children: [
                                  Text(
                                    widget.product.price.toString(),
                                    style: AppWidget.simeboldTestferildStyle(),
                                  ),
                                  SizedBox(
                                    width: 30,
                                  ),
                                  Text(
                                    "${widget.product.price + widget.product.price / 2}",
                                    //style: AppWidget.lightTestferildStyle(),
                                    style: TextStyle(
                                      fontSize: 17,

                                      decoration: TextDecoration
                                          .lineThrough, // Adds underline
                                      decorationColor: const Color.fromARGB(255,
                                          109, 107, 107), // Underline color
                                      decorationThickness:
                                          2.0, // Underline thickness
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Spacer(),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: Image.network(
                              "${API.hostconnect}/prodact_item/${widget.product.image}",
                              width: 110,
                              height: 110,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 40,
                  ),
                  Text(
                    "SHIPPING ADDRESS",
                    style: AppWidget.boldTestferildStyle(),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Material(
                    borderRadius: BorderRadius.circular(10),
                    elevation: 5,
                    child: Container(
                      //width: MediaQuery.of(context).size.width,
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        //mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: 10),
                          Text(
                            "Name",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            controller: buyernamecontroller,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'please Enter name';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: "Enter your name ...",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(7),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "Phone number",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            controller: phonenumbercontroller,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'please Enter phone number';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: "Enter your phone number",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(7),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "ADDRESS",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            controller: buyeraddresscontroller,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'please Enter address';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: "Enter your address",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(7),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "PLACE",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            controller: buyerPlasceController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'please Enter plase';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: "Enter your place...",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(7),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "Pincode",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            controller: buyerPincodeController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'please Enter pincode';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: "Enter your pincode",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(7),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "State",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            controller: buyerStateController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'please Enter state';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: "Select your state",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(7),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "City",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            controller: buyerCityController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'please Enter city';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: "Enter your city",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(7),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Text(
                    "PAYMENT",
                    style: AppWidget.boldTestferildStyle(),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Material(
                    borderRadius: BorderRadius.circular(10),
                    elevation: 5,
                    child: Container(
                      //width: MediaQuery.of(context).size.width,
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        //mainAxisSize: MainAxisSize.min,
                        children: [
                          CheckboxListTile(
                            title: Text("Cache on delivery(COD)"),
                            value: _cod,
                            onChanged: (bool? value) {
                              setState(() {
                                _cod = value!;
                                //_checkCod();
                                _online = false; // Uncheck other option
                                _updatePaymentMethod();
                              });
                            },
                            controlAffinity: ListTileControlAffinity.leading,
                          ),
                          Container(
                            height: 1.0,
                            color: Colors.black,
                            margin: EdgeInsets.symmetric(vertical: 9.0),
                          ),
                          CheckboxListTile(
                            title: Text("Online payment"),
                            value: _online,
                            onChanged: (bool? value) {
                              setState(() {
                                _online = value!;
                                // _checkonlinepay();
                                _cod = false; // Uncheck other option
                                _updatePaymentMethod();
                              });
                            },
                            controlAffinity: ListTileControlAffinity.leading,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Text("ORDER SUMMARY", style: AppWidget.boldTestferildStyle()),
                  SizedBox(
                    height: 20,
                  ),
                  Material(
                    borderRadius: BorderRadius.circular(10),
                    elevation: 5,
                    child: Container(
                      //width: MediaQuery.of(context).size.width,
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        //mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: Image.network(
                                  "${API.hostconnect}/prodact_item/${widget.product.image}",
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.product.name,
                                    style: AppWidget.simeboldTestferildStyle(),
                                  ),
                                  SizedBox(
                                    height: 0,
                                  ),
                                  Text(
                                    limitWords(widget.product.description, 5),
                                    maxLines: 2, // Allows only 2 lines
                                    overflow: TextOverflow.ellipsis,
                                    style: AppWidget.lightTestferildStyle(),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                              Spacer(),
                              Text(
                                widget.product.price.toString(),
                                style: AppWidget.simeboldTestferildStyle(),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Row(
                            children: [
                              Text(
                                "Subtotal",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  //fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Text(
                                widget.product.price.toString(),
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  //fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              Text(
                                "Shipping",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  //fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Text(
                                "${shinpingdelivery.toString()}.00",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  //fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 25,
                          ),
                          Row(
                            children: [
                              Text(
                                "Total",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Text(
                                "${widget.product.price + shinpingdelivery}",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: Color.fromARGB(255, 255, 255, 255),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Text(
                "Total: ${widget.product.price + shinpingdelivery}",
                style: TextStyle(
                  color: const Color.fromARGB(255, 0, 0, 0),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacer(),
              GestureDetector(
                onTap: () {
                  if (_fromkey.currentState!.validate()) {
                    if (_cod == true) {
                      uploadAd();
                    } else {
                     // print("online payment");
                    }
                  }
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
                          ? const Color.fromARGB(255, 41, 123, 27)
                          : const Color.fromARGB(255, 33, 75, 38),
                      borderRadius: BorderRadius.circular(8)),
                  child: const Padding(
                    padding: EdgeInsets.all(13.0),
                    child: Row(
                      children: [
                        Text(
                          "Complete Order",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.0,
                              fontFamily: 'Poppins'),
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Icon(
                          Icons.shopping_cart,
                          color: Colors.white,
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
