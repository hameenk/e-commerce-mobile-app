//import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:sql_commerc/admin/drawer_admin.dart';
import 'package:sql_commerc/admin/order_notification.dart';
import 'package:sql_commerc/admin/product_item.dart';
import 'package:sql_commerc/api_connection/api_connection.dart';
import 'package:sql_commerc/myservies/appwidget.dart';
//import 'package:get/get.dart';

class AdminUplordItems extends StatefulWidget {
  const AdminUplordItems({super.key});

  @override
  State<AdminUplordItems> createState() => _AdminUplordItemsState();
}

class _AdminUplordItemsState extends State<AdminUplordItems> {
  //final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ImagePicker imagePicker = ImagePicker();
  XFile? pickedImageXfile;
  final _formKey = GlobalKey<FormState>();
  final itemnameController = TextEditingController();
  final ratingnameController = TextEditingController();
  final tagesnameController = TextEditingController();
  final pricenameController = TextEditingController();
  final sizesnameController = TextEditingController();
  final colorsnameController = TextEditingController();
  final decriptionnameController = TextEditingController();
  //var imageLink = "";
  File? _image;
//defauitScreen methods.
  captureImageWithphoneCamera() async {
    pickedImageXfile = await imagePicker.pickImage(source: ImageSource.camera);
    Get.back();
    setState(() {
      if (pickedImageXfile != null) {
        _image = File(pickedImageXfile!.path);
      }
    });
  }

  picImageFormphoneGallary() async {
    pickedImageXfile = await imagePicker.pickImage(source: ImageSource.gallery);
    Get.back();
    setState(() {
      if (pickedImageXfile != null) {
        _image = File(pickedImageXfile!.path);
      }
    });
  }

  Future uploadAd() async {
    if (_image == null ||
        itemnameController.text.isEmpty ||
        pricenameController.text.isEmpty ||
        decriptionnameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("All fields are required!"),
      ));
      return;
    }

    var uri =
        Uri.parse(API.insertproduct); // Change IP if testing on a real device

    var request = http.MultipartRequest("POST", uri);

    request.fields["name"] = itemnameController.text;
    request.fields["price"] = pricenameController.text;
    request.fields["description"] = decriptionnameController.text;
    request.files.add(await http.MultipartFile.fromPath("image", _image!.path));
    var response = await request.send();

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Ad uploadedas successfully"),
        ),
      );
      setState(() {
        itemnameController.clear();
        pricenameController.clear();
        decriptionnameController.clear();
        pickedImageXfile = null;
        _image = null;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Failed to upload ad"),
      ));
    }
  }

  showDialogBoxForImagePickingandCapturing() {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            "Choose an option",
            style: TextStyle(color: Color.fromARGB(255, 101, 25, 105)),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text("Pick from Gallery"),
                onTap: () {
                  picImageFormphoneGallary();
                },
              ),
              ListTile(
                title: const Text("Capture with Camera"),
                onTap: () {
                  captureImageWithphoneCamera();
                },
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  title: const Text(
                    "Cancel",
                    style: TextStyle(color: Color.fromARGB(255, 235, 70, 58)),
                  ),
                  contentPadding: EdgeInsets.only(
                      left: 0.0), // Adjust the padding as needed
                  onTap: () {
                    Get.back();
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

//defaultScreen methods ends here.

  Widget defaultScreen() {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 255, 255, 255),
                Color.fromARGB(255, 255, 255, 255),
              ],
            ),
          ),
        ),
        automaticallyImplyLeading: false,
        title: Text(
          "Welcome Admin",
          style: TextStyle(color: const Color.fromARGB(255, 38, 72, 93)),
        ),
        centerTitle: false,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: const Color.fromARGB(255, 0, 0, 0),
          ),
          onPressed: () {
            Get.to(Drawer());
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.menu),
            onPressed: () {
              Get.to(ProductItem());
            },
          ),
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {
              // print("Notifications Clicked");
              Get.to(OrderNotification());
            },
          ),
        ],
      ),
      drawer: const MyDrawer(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              //const Color.fromARGB(255, 102, 166, 218),
              const Color.fromARGB(255, 16, 69, 121),
              const Color.fromARGB(255, 16, 69, 121),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.add_photo_alternate_rounded,
                color: Colors.white,
                size: 200,
              ),
              GestureDetector(
                onTap: () {
                  showDialogBoxForImagePickingandCapturing();
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  width: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color.fromARGB(255, 14, 13, 13),
                        Color.fromARGB(255, 0, 103, 90)
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Text("Add New Item",
                        style: TextStyle(
                            color: Color.fromARGB(255, 255, 255, 255),
                            fontSize: 22)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget uploaditemFormScreen() {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Upload Item"),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_circle_left_outlined,
            color: const Color.fromARGB(255, 0, 0, 0),
          ),
          onPressed: () {
            setState(() {
              pickedImageXfile = null;
              _image = null;
            });
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          color: const Color.fromARGB(255, 171, 168, 168),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Container(
                  height: 300,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: FileImage(
                        File(_image!.path),
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextFormField(
                    controller: itemnameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please Enter item name';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(
                              color: Color.fromARGB(255, 121, 121, 121))),
                      hintText: 'Item name',
                      hintStyle: AppWidget.simeboldTestferildStyle(),
                      prefixIcon: const Icon(Icons.shopping_bag_outlined),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextFormField(
                    controller: pricenameController,
                    validator: (values) {
                      if (values == null || values.isEmpty) {
                        return 'please Enter item prices';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(
                                color: Color.fromARGB(255, 121, 121, 121))),
                        hintText: 'Prices',
                        hintStyle: AppWidget.simeboldTestferildStyle(),
                        prefixIcon: const Icon(Icons.price_change)),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextFormField(
                    controller: decriptionnameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please Enter item description';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(
                                color: Color.fromARGB(255, 0, 0, 0))),
                        hintText: 'item description',
                        hintStyle: AppWidget.simeboldTestferildStyle(),
                        prefixIcon: const Icon(Icons.description)),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextFormField(
                    controller: ratingnameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please Enter item rating';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(
                              color: Color.fromARGB(255, 121, 121, 121))),
                      hintText: 'item rating',
                      hintStyle: AppWidget.simeboldTestferildStyle(),
                      prefixIcon: const Icon(Icons.rate_review),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextFormField(
                    controller: tagesnameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please Enter item #tages';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(
                                color: Color.fromARGB(255, 121, 121, 121))),
                        hintText: '#tages',
                        hintStyle: AppWidget.simeboldTestferildStyle(),
                        prefixIcon: const Icon(Icons.tag_rounded)),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextFormField(
                    controller: sizesnameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please Enter item Sizes';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(
                                color: Color.fromARGB(255, 121, 121, 121))),
                        hintText: 'item sizes',
                        hintStyle: AppWidget.simeboldTestferildStyle(),
                        prefixIcon: const Icon(Icons.photo_size_select_large)),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                ElevatedButton(
                  onPressed: () {
                    uploadAd();
                  },
                  style: ElevatedButton.styleFrom(
                    foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                    backgroundColor:
                        const Color.fromARGB(255, 0, 0, 0), // Text color
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(10), // Rounded corners
                    ),
                    padding: EdgeInsets.symmetric(
                        horizontal: 30, vertical: 18), // Padding
                  ),
                  child: const Text("Upload"),
                ),
                SizedBox(
                  height: 40,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  @override
  Widget build(BuildContext context) {
    return pickedImageXfile == null ? defaultScreen() : uploaditemFormScreen();
  }
}
