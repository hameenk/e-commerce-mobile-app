import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:sql_commerc/myservies/appwidget.dart';

class Wallet extends StatefulWidget {
  const Wallet({super.key});

  @override
  State<Wallet> createState() => _WalletState();
}

class _WalletState extends State<Wallet> {
  Razorpay? _razorpay;
  final _aneen = 1;
  TextEditingController amountcontrller = TextEditingController();
  //TextEditingValue amountnumcontroller = const TextEditingValue();

  void _hanlepaymentSuccess(PaymentSuccessResponse responese) async {
    add = int.parse(wallet!) + _aneen;
    // await SharePreferencceHelper().saveUserWallet(add.toString());
    //await DatabaseMethods().updateUserwallet(id!, add.toString());
    // Fluttertoast.showToast(
    //  msg: "success payment: ${responese.paymentId}", timeInSecForIosWeb: 4);
    ScaffoldMessenger.of(context).showSnackBar((const SnackBar(
        backgroundColor: Color.fromARGB(255, 53, 122, 32),
        content: Text(
          " Registered Successfully...",
          style: TextStyle(fontSize: 20.0),
        ))));
    await getthesharedpref();
  }

  void _handlepaymentError(PaymentFailureResponse responese) {
    Fluttertoast.showToast(
        msg: "ERROR HERE:${responese.code}-${responese.message}",
        timeInSecForIosWeb: 4);
  }

  void _handlepaymentwallet(ExternalWalletResponse responese) {
    Fluttertoast.showToast(
        msg: "EXTERNAL_wALLET IS:${responese.walletName}",
        timeInSecForIosWeb: 4);
  }

  @override
  void initState() {
    ontheload();
    super.initState();
    _razorpay = Razorpay();
    _razorpay?.on(Razorpay.EVENT_EXTERNAL_WALLET, _handlepaymentwallet);
    _razorpay?.on(Razorpay.EVENT_PAYMENT_ERROR, _handlepaymentError);
    _razorpay?.on(Razorpay.EVENT_PAYMENT_SUCCESS, _hanlepaymentSuccess);
  }

  void makePayment(final amount) async {
    var options = {
      'key': 'rzp_test_2W3OaYpcRA2lbd',
      'amount': amount,
      'name': "Hameen",
      'description': 'iphone 15',
      'prefill': {
        'contact': "+919745233071",
        'email': 'hameenmohammed9@gmail.com'
      }
    };
    try {
      _razorpay?.open(options);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

//storedatabase and give output.
  String? wallet, id;
  int? add;

  getthesharedpref() async {
    wallet = 100.toString();
    id = 10.toString();
    setState(() {});
  }

  ontheload() async {
    await getthesharedpref();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.only(top: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Material(
                elevation: 2.0,
                child: Container(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Center(
                        child: Text(
                      "Wallet",
                      style: AppWidget.heardlineTestferildStyle(),
                    )))),
            const SizedBox(
              height: 30.0,
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 239, 238, 238)),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/wallet.png',
                    height: 60,
                    width: 60,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(
                    width: 40.0,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "your wallet",
                        style: AppWidget.lightTestferildStyle(),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        "\$ $wallet",
                        style: AppWidget.heardlineTestferildStyle(),
                      )
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 5),
              child: Text(
                "Add momey",
                style: AppWidget.simeboldTestferildStyle(),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    makePayment(20000);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFE9E2E2)),
                        borderRadius: BorderRadius.circular(5)),
                    child: Text(
                      "\$200",
                      style: AppWidget.simeboldTestferildStyle(),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE9E2E2)),
                      borderRadius: BorderRadius.circular(5)),
                  child: Text(
                    "\$" "500",
                    style: AppWidget.simeboldTestferildStyle(),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE9E2E2)),
                      borderRadius: BorderRadius.circular(5)),
                  child: Text(
                    "\$" "1000",
                    style: AppWidget.simeboldTestferildStyle(),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE9E2E2)),
                      borderRadius: BorderRadius.circular(5)),
                  child: Text(
                    "\$" "2000",
                    style: AppWidget.simeboldTestferildStyle(),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 18,
            ),
            GestureDetector(
              onTap: () {
                openEdit();
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20.0),
                padding: const EdgeInsets.symmetric(vertical: 14.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: const Color(0xFF008080),
                    borderRadius: BorderRadius.circular(10)),
                child: const Center(
                  child: Text(
                    "Add Money",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontFamily: 'poppins',
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Future openEdit() => showDialog(
      context: context,
      builder: (context) => AlertDialog(
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(Icons.cancel)),
                      const SizedBox(
                        width: 39,
                      ),
                      Center(
                        child: Text(
                          "add Money",
                          style: AppWidget.simeboldTestferildStyle(),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TextField(
                    controller: amountcontrller,
                    decoration: InputDecoration(
                        hintText: "add money",
                        hintStyle: const TextStyle(
                            color: Color.fromARGB(149, 135, 132, 132),
                            fontSize: 12),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8))),
                  ),
                  const SizedBox(
                    height: 18,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);

                          makePayment(amountcontrller.text);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                              color: const Color.fromARGB(248, 21, 136, 117),
                              border: Border.all(
                                  color:
                                      const Color.fromARGB(255, 226, 227, 233)),
                              borderRadius: BorderRadius.circular(5)),
                          child: const Padding(
                            padding: EdgeInsets.all(3.0),
                            child: Text(
                              "Pay",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ));
}
