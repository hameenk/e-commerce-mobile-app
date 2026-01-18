import 'dart:convert';

//import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart' as http;
import 'package:sql_commerc/api_connection/api_connection.dart';
import 'package:sql_commerc/myservies/appwidget.dart';
import 'package:sql_commerc/users/MODEL/prodact.dart';
import 'package:sql_commerc/users/chatbot/chatbot.dart';
import 'package:sql_commerc/users/fragments/addtocart.dart';
import 'package:sql_commerc/users/fragments/prodact_details.dart';
import 'package:sql_commerc/users/fragments/searchbarin.dart';
import 'package:sql_commerc/users/userPreferances/current_user.dart';
//import 'package:sql_commerc/users/MODEL/prodact.dart';

class HomeFragment extends StatefulWidget {
  HomeFragment({super.key});

  @override
  _HomeFragmentState createState() => _HomeFragmentState();
}

class _HomeFragmentState extends State<HomeFragment> {
  bool cake = false;
  bool pizza = false;
  bool burger = false;
  bool ice_ceam = false;

  final ProducttUser = Get.put(CurrentUser());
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

  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    // AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
    //   if (!isAllowed) {
    //     // This is just a basic example. For real apps, you must show some
    //     // friendly dialog box before call the request method.
    //     // This is very important to not harm the user experience
    //     AwesomeNotifications().requestPermissionToSendNotifications();
    //   }
    // });
    super.initState();
    fetchProducts();
  }

  bool _buttonColor = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 30.0, left: 20.0, right: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Hello ${ProducttUser.user.user_name}",
                    style: AppWidget.boldTestferildStyle(),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => AddToCartPage());
                    },
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10)),
                      child: const Icon(
                        Icons.shopping_cart,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 8,
              ),
              Row(
                children: [
                  Text(
                    "Welcome to Ecommerce",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.normal,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              // Padding(
              //   padding: const EdgeInsets.all(8.0),
              //   child: TextField(
              //     readOnly: true,
              //     onTap: () {
              //       Navigator.push(
              //         context,
              //         MaterialPageRoute(
              //           builder: (context) => ProductSearchScreen(),
              //         ),
              //       );
              //     },
              //     decoration: InputDecoration(
              //       hintText: "Search for products...",
              //       prefixIcon: Icon(Icons.search),
              //       border: OutlineInputBorder(
              //         borderRadius: BorderRadius.circular(25),
              //       ),
              //     ),
              //   ),
              // ),
              SearchBar(
                leading: Icon(
                  Icons.search,
                  color: Colors.black,
                ),
                hintText: "Search for products...",
                controller: controller,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductSearchScreen(
                        serchtext: controller.text,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(
                height: 24,
              ),
              _showitem(),
              const SizedBox(
                height: 15,
              ),
              _horizonallist(),
              const SizedBox(
                height: 10,
              ),
              _showitemdownscllor()
            ],
          ),
        ),
      ),
      floatingActionButton: GestureDetector(
        onTapDown: (_) {
          // Trigger when the button is pressed
          setState(() {
            _buttonColor = true;
          });
        },
        onTapUp: (_) {
          // Trigger when the button is released
          setState(() {
            _buttonColor = false;
          });
        },
        onTapCancel: () {
          // Trigger if the tap gesture is canceled
          setState(() {
            _buttonColor = false;
          });
        },
        child: FloatingActionButton(
          backgroundColor: _buttonColor
              ? const Color.fromARGB(255, 114, 117, 116)
              : Colors.blue,
          onPressed: () {
            Get.to(chatbot());
            // Add your action here
            print('FloatingActionButton Pressed!');
          },
          child: ClipOval(
            child: SizedBox(
              height: 48,
              width: 48,
              child: Image.asset(
                "assets/images/istockphoto-1010001882-612x612.jpg",
                fit: BoxFit.cover,
              ),
            ),
          ),
          // child: Icon(
          //   Icons.chat,
          //   color: const Color.fromARGB(255, 255, 255, 255),
          // ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ), // You can customize this icon
        ),
      ),
    );
  }

  String limitWords(String text, int wordLimit) {
    List<String> words = text.split(' ');
    if (words.length > wordLimit) {
      return words.take(wordLimit).join(' ') + '...'; // Adds "..." at the end
    }
    return text;
  }

  Widget _horizonallist() {
    return SizedBox(
      height: 300, // Set a fixed height for horizontal scrolling
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // Makes the list horizontal
        itemCount: products.length,
        itemBuilder: (context, index) {
          var mrps = products[index].price + (products[index].price / 2);
          return GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Details(
                      product: products[index],
                    ),
                  ));
            },
            child: Container(
              width: 180, // Set a fixed width for each card
              margin: const EdgeInsets.all(8),
              child: Material(
                elevation: 5.0,
                borderRadius: BorderRadius.circular(15),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20.0),
                        child: Image.network(
                          "${API.hostconnect}/prodact_item/${products[index].image}",
                          height: 150,
                          width: 150, // Adjusts to the card width
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        products[index].name,
                        maxLines: 1, // Ensures the text doesn't overflow
                        overflow: TextOverflow.ellipsis,
                        style: AppWidget.simeboldTestferildStyle(),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        limitWords(products[index].description, 2),
                        maxLines: 2, // Allows only 2 lines
                        overflow:
                            TextOverflow.ellipsis, // Shows "..." if too long
                        style: AppWidget.lightTestferildStyle(),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            "\$${products[index].price}",
                            style: AppWidget.simeboldTestferildStyle(),
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          Text(
                            "\$$mrps",
                            //style: AppWidget.lightTestferildStyle(),
                            style: TextStyle(
                              fontSize: 14,

                              decoration:
                                  TextDecoration.lineThrough, // Adds underline
                              decorationColor: const Color.fromARGB(
                                  255, 109, 107, 107), // Underline color
                              decorationThickness: 2.0, // Underline thickness
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _showitemdownscllor() {
    return ListView.builder(
      shrinkWrap: true, // Important!
      physics: NeverScrollableScrollPhysics(),
      itemCount: products.length,
      itemBuilder: (context, index) {
        var mrps = products[index].price + (products[index].price / 2);
        return SingleChildScrollView(
          //scrollDirection: Axis.horizontal,
          child: GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Details(
                  product: products[index],
                ),
              ),
            ),
            child: Column(
              children: [
                //CARD.
                Material(
                  borderRadius: BorderRadius.circular(20),
                  elevation: 5,
                  child: Container(
                    //width: MediaQuery.of(context).size.width,
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      //mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.network(
                            "${API.hostconnect}/prodact_item/${products[index].image}",
                            width: 140,
                            height: 140,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              products[index].name,
                              style: AppWidget.simeboldTestferildStyle(),
                            ),
                            Text(
                              limitWords(products[index].description, 3),
                              maxLines: 2, // Allows only 2 lines
                              overflow: TextOverflow.ellipsis,
                              style: AppWidget.lightTestferildStyle(),
                            ),
                            Row(
                              children: [
                                Text(
                                  "\$${products[index].price}",
                                  style: AppWidget.simeboldTestferildStyle(),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  "\$$mrps",
                                  //style: AppWidget.lightTestferildStyle(),
                                  style: TextStyle(
                                    fontSize: 14,

                                    decoration: TextDecoration
                                        .lineThrough, // Adds underline
                                    decorationColor: const Color.fromARGB(
                                        255, 109, 107, 107), // Underline color
                                    decorationThickness:
                                        2.0, // Underline thickness
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _showitem() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            cake = true;
            pizza = false;
            burger = false;
            ice_ceam = false;
            setState(() {});
          },
          child: Material(
            elevation: 5.0,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                  color: cake
                      ? Colors.black
                      : const Color.fromARGB(255, 246, 232, 232),
                  borderRadius: BorderRadius.circular(10)
                  // Border color
                  ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  "cakes",
                  style: TextStyle(
                    color: cake
                        ? const Color.fromARGB(255, 255, 255, 255)
                        : Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            cake = false;
            ice_ceam = true;
            pizza = false;
            burger = false;
            setState(() {});
          },
          child: Material(
            elevation: 5.0,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                  color: ice_ceam
                      ? Colors.black
                      : const Color.fromARGB(255, 239, 225, 225),
                  borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  "bages",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: ice_ceam
                        ? Colors.white
                        : const Color.fromARGB(255, 117, 116, 116),
                  ),
                ),
              ),
            ),
          ),
        ),
        //2 button icecerm.
        GestureDetector(
          onTap: () {
            cake = false;
            ice_ceam = true;
            pizza = false;
            burger = false;
            setState(() {});
          },
          child: Material(
            elevation: 5.0,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                  color: ice_ceam
                      ? Colors.black
                      : const Color.fromARGB(255, 239, 225, 225),
                  borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  "BOOK",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: ice_ceam
                        ? Colors.white
                        : const Color.fromARGB(255, 117, 116, 116),
                  ),
                ),
              ),
            ),
          ),
        ),
        //3 button pizza.
        GestureDetector(
          onTap: () {
            pizza = true;
            cake = false;
            burger = false;
            ice_ceam = false;
            setState(() {});
          },
          child: Material(
            elevation: 5.0,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                  color: pizza
                      ? Colors.black
                      : const Color.fromARGB(255, 239, 225, 225),
                  borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  "pizza",
                  style: TextStyle(
                    color: pizza ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            pizza = false;
            cake = false;
            burger = true;
            ice_ceam = false;
            setState(() {});
          },
          child: Material(
            elevation: 5.0,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                  color: burger
                      ? Colors.black
                      : const Color.fromARGB(255, 239, 225, 225),
                  borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  "burger",
                  style: TextStyle(
                    color: burger ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
