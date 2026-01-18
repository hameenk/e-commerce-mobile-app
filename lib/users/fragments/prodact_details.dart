//import 'package:e_commerse/widget/widget_support.dart';
//import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sql_commerc/api_connection/api_connection.dart';
import 'package:sql_commerc/myservies/appwidget.dart';
import 'package:sql_commerc/users/MODEL/prodact.dart';
import 'package:sql_commerc/users/fragments/checkoutpage.dart';
import 'package:sql_commerc/users/userPreferances/addtocartprferance.dart';
//import 'package:sql_commerc/users/userPreferances/addtocart/addtocart.dart';

class Details extends StatefulWidget {
  final Product product;

  Details({required this.product});
  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  @override
  void activate() {
    // TODO: implement activate
    super.activate();
  }

  bool _isTapped = false;
  bool _isTappeda = false;
  int a = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.only(left: 20.0, right: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.arrow_back_ios_new_outlined,
                  color: Colors.black,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(20.0),
                child: Image.network(
                  "${API.hostconnect}/prodact_item/${widget.product.image}",
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height / 2.5,
                  fit: BoxFit.fill,
                ),
              ),
              const SizedBox(
                height: 25,
              ),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "birthday cake",
                        style: AppWidget.simeboldTestferildStyle(),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        widget.product.name,
                        style: AppWidget.boldTestferildStyle(),
                      )
                    ],
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      if (a > 1) {
                        --a;
                      }
                      setState(() {});
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(8)),
                      child: const Icon(
                        Icons.remove,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    a.toString(),
                    style: AppWidget.heardlineTestferildStyle(),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  GestureDetector(
                    onTap: () {
                      if (a < 10) {
                        ++a;
                      }

                      setState(() {});
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(8)),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              Text(
                """ ${widget.product.description} The Black Forest cake, or Schwarzwälder Kirschtorte, is a classic German dessert made up of several layers of chocolate sponge cake. Each layer is filled with whipped cream and cherries, giving the cake a delightful combina- tion of textures and flavors. Often, the layers are brushed with Kirsch, a clear cherry brandy, which adds moisture and a subtle cherry flavorto the cake. Once the layers are stacked, the cake is generously coated with more whipped cream, sprinkled with choco shavings, and decorated with fresh cherries on top. This creates a visually appealing and delicious cake that is perfect for any celebration or special occasion. The combination of creamy, fruity, and chocolatey elements makes it a favorite amo
                    ng dessert lovers.   ${widget.product.description}""",
                maxLines: 6,
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Text(
                    "Delivery Time",
                    style: AppWidget.boldTestferildStyle(),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  const Icon(
                    Icons.alarm,
                    color: Colors.black,
                  ),
                  const SizedBox(
                    width: 3,
                  ),
                  Text(
                    "30 min",
                    style: AppWidget.boldTestferildStyle(),
                  )
                ],
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Total Price",
                          style: AppWidget.simeboldTestferildStyle(),
                        ),
                        Text(
                          "\$${widget.product.price * a}",
                          style: AppWidget.heardlineTestferildStyle(),
                        )
                      ],
                    ),
                    GestureDetector(
                      onTap: () async {
                        await CartHelper.addToCart(widget.product, a);
                        Get.snackbar("Success", "Item added to cart",
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.green,
                            colorText: Colors.white);
                      },
                      onTapDown: (_) {
                        // Trigger when the button is pressed
                        setState(() {
                          _isTapped = true;
                        });
                      },
                      onTapUp: (_) {
                        // Trigger when the button is released
                        setState(() {
                          _isTapped = false;
                        });
                      },
                      onTapCancel: () {
                        // Trigger if the tap gesture is canceled
                        setState(() {
                          _isTapped = false;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            color: _isTapped
                                ? const Color.fromARGB(255, 70, 70, 70)
                                : const Color.fromARGB(255, 0, 0, 0),
                            borderRadius: BorderRadius.circular(8)),
                        child: const Padding(
                          padding: EdgeInsets.all(13.0),
                          child: Row(
                            children: [
                              Text(
                                "Add to cart",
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
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.to(checkoutpage(
                          product: widget.product,
                        ));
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
                                ? const Color.fromARGB(255, 211, 230, 142)
                                : const Color.fromARGB(255, 225, 218, 7),
                            borderRadius: BorderRadius.circular(8)),
                        child: const Padding(
                          padding: EdgeInsets.all(13.0),
                          child: Row(
                            children: [
                              Text(
                                "Buy Now",
                                style: TextStyle(
                                  color: Color.fromARGB(255, 0, 0, 0),
                                  fontSize: 18.0,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class Fontweight {}
