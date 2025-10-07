import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:first_app/Service/Constant.dart';
import 'package:first_app/Service/database.dart';
import 'package:first_app/Service/shared_pref.dart';
import 'package:first_app/UiHelper/UiHelper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;
import 'package:random_string/random_string.dart';

import 'orderScreen.dart';

class DetailScreen extends StatefulWidget {
  String image,name,price;
   DetailScreen({super.key,required this.image,required this.price,required this.name, });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  TextEditingController addressController = TextEditingController();
  String?name,id,email,address,wallet;
  int myQuantity = 1;
  int totalPrice = 0;
  Map<String, dynamic>? paymentIntent;
  getTheSharedPref() async {
    name = await SharedPreferenceHelper().getUserName();
    id = await SharedPreferenceHelper().getUserId();
    email = await SharedPreferenceHelper().getUserEmail();
    print("Name: $name, Email: $email"); // Add this for debugging
    setState(() {});
  }

  getUserWallet()async{
    await getTheSharedPref();
    QuerySnapshot querySnapshot=await DataBaseMethods().getUserWalletByEmail(email!);
    wallet="${querySnapshot.docs[0]["Wallet"]}";
    print(Icons.wallet);
    setState(() {

    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
   getUserWallet();
    // id = widget.userId;
    // address=widget.address;
    // name = widget.userName;
    // email = widget.userEmail;
    totalPrice = int.parse(widget.price);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 35, left: 15,right: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      color: Color(0xffef2b39),
                      borderRadius: BorderRadius.circular(30)
                  ),
                  child: Icon(
                    Icons.arrow_back, size: 30, color: Colors.white,)),
            ),
            Center(
              child: Image.asset(widget.image,
                height: MediaQuery
                    .of(context)
                    .size
                    .height * 0.30,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: 10,),
            Text(widget.name, style: UiHelper.CustomHeadingText(),),
            Text('\$' + widget.price, style: UiHelper.PizzaPrizestyle(),),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Text(
                'Cheese pizza, a classic and beloved dish, is a simple yet delightful creation that has stood the test of time. With its rich history and timeless appeal, it’s no wonder that it remains a go-to choice for pizza lovers all around the world. But what exactly is cheese pizza?',
                maxLines: 6,overflow: TextOverflow.ellipsis,style: UiHelper.CustomSubText(),
              ),
            ),
            SizedBox(height: 20,),
            Text("Quantity", style: UiHelper.CustomSubText(),),
            SizedBox(height: 10,),
            Row(
              children: [
                Material(
                  elevation: 3.0,
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        if (myQuantity > 1) {
                          myQuantity--;
                          totalPrice = totalPrice - int.parse(widget.price);
                        }
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: Color(0xffef2b39),
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: Icon(Icons.remove, size: 30, color: Colors.white,),
                    ),
                  ),
                ),
                SizedBox(width: 20,),
                Text('$myQuantity', style: UiHelper.CustomHeadingText(),),
                SizedBox(width: 20,),
                Material(
                  elevation: 3.0,
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        myQuantity++;
                        totalPrice = totalPrice + int.parse(widget.price);
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: Color(0xffef2b39),
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: Icon(Icons.add, size: 30, color: Colors.white,),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Material(
                  borderRadius: BorderRadius.circular(18),
                  elevation: 3.0,
                  child: Container(
                    height: 50,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Color(0xffef2b39),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Center(
                      child: Text('\$${totalPrice}',
                        style: UiHelper.WhiteTextFieldStyle(),),
                    ),
                  ),
                ),
                SizedBox(width: 20,),
                Material(
                  borderRadius: BorderRadius.circular(18),
                  elevation: 3.0,
                  child: Container(
                    height: 65,
                    width: 180,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: GestureDetector(
                      onTap: ()async{

                          FocusScope.of(context).unfocus();

                          try {
                            if (address == null || address!.isEmpty) {
                              await showAddressDialog();
                            } else if(int.parse(wallet!)>totalPrice){
                              // await makePayment(totalPrice.toString());
                              int updatedWallet=int.parse(wallet!)-totalPrice;
                              await DataBaseMethods().updateUserWallet(updatedWallet.toString(), id!);
                              String orderId = randomAlphaNumeric(10);
                              Map<String, dynamic> userOrderMap = {
                                "Name": name??'unknown',
                                "Id": id,
                                "Quantity": myQuantity.toString(),
                                "Total": totalPrice.toString(),
                                "Email": email??'unknown',
                                "OrderId": orderId,
                                "FoodName": widget.name,
                                "FoodImage": widget.image,
                                "Status": "pending",
                                "address":address==null?addressController.text:address,
                              };

                              await DataBaseMethods().addUserOrderDetails(userOrderMap, id!, orderId);
                              await DataBaseMethods().addAdminOrderDetails(userOrderMap, orderId);

                              if (!mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  backgroundColor: Colors.green,
                                  content: Text("Order Placed Successfully", style: TextStyle(fontSize: 18)),
                                  duration: Duration(seconds: 2),
                                ),
                              );

                              await Future.delayed(const Duration(milliseconds: 800));

                              if (!mounted) return;

                              await showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  content: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Icon(Icons.check_circle, color: Colors.green),
                                      SizedBox(width: 10),
                                      Text("Payment Successful"),
                                    ],
                                  ),
                                ),
                              );
                            }
                            else{
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  backgroundColor: Colors.red,
                                  content: Text("Insufficient Money", style: TextStyle(fontSize: 18)),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }

                            // ✅ Let makePayment / displayPaymentSheet handle all UI feedback
                          } catch (e) {
                            print("Payment error: $e");
                            // ❌ Do not show success here
                          }
                      },
                      child: Center(
                        child: Text('ORDER NOW',
                          style: UiHelper.WhiteTextFieldStyle(),),
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
// 1. Correct `calculateAmount` method
  String calculateAmount(String amount) {
    final calculatedAmount = (int.parse(amount) * 100);
    return calculatedAmount.toString();
  }

// 2. Fix `makePayment`
  Future<void> makePayment(String amount) async {
    try {
      paymentIntent = await createPaymentIntent(amount, "USD");

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntent!['client_secret'], // correct key
          style: ThemeMode.dark,
          merchantDisplayName: "James",
        ),
      );

      // Proceed with displaying the payment sheet
      await displayPaymentSheet(amount);

    } catch (e) {
      print('Payment initiation error: $e');
      // Any error during initiation should be handled here and return to stop the flow
      return; // Terminate further processing if there's an issue
    }
  }

  Future<void> displayPaymentSheet(String amount) async {
    try {
      await Stripe.instance.presentPaymentSheet();

      // ✅ SUCCESS — save order & show success UI
      String orderId = randomAlphaNumeric(10);
      Map<String, dynamic> userOrderMap = {
        "Name": name??'unknown',
        "Id": id,
        "Quantity": myQuantity.toString(),
        "Total": totalPrice.toString(),
        "Email": email??'unknown',
        "OrderId": orderId,
        "FoodName": widget.name,
        "FoodImage": widget.image,
        "Status": "pending",
        "address":address==null?addressController.text:address,
      };

      await DataBaseMethods().addUserOrderDetails(userOrderMap, id!, orderId);
      await DataBaseMethods().addAdminOrderDetails(userOrderMap, orderId);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.green,
          content: Text("Order Placed Successfully", style: TextStyle(fontSize: 18)),
          duration: Duration(seconds: 2),
        ),
      );

      await Future.delayed(const Duration(milliseconds: 800));

      if (!mounted) return;

      await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          content: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 10),
              Text("Payment Successful"),
            ],
          ),
        ),
      );

      paymentIntent = null;

    } on StripeException catch (e) {
      print('Payment cancelled or failed: $e');

      if (!mounted) return;

      // ❌ Show cancel message only, not success
      await showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          content: Text('Payment Cancelled'),
        ),
      );
    } catch (e) {
      print('Unknown error: $e');

      if (!mounted) return;

      await showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          content: Text('An error occurred. Please try again.'),
        ),
      );
    }
  }





// 4. Fix `createPaymentIntent`
  Future<Map<String, dynamic>> createPaymentIntent(String amount, String currency) async {
    try {
      Map<String, dynamic> body = {
        'amount': calculateAmount(amount),
        'currency': currency,
        'payment_method_types[]': 'card',
      };

      var response = await http.post(
        Uri.parse("https://api.stripe.com/v1/payment_intents"),
        headers: {
          'Authorization': 'Bearer $secretkey', // make sure this is securely stored
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: body,
      );
      return jsonDecode(response.body);
    } catch (err) {
      print("Error creating payment intent: ${err.toString()}");
      rethrow;
    }
  }
  Future<void> showAddressDialog() async {
    TextEditingController addressController = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Enter Delivery Address"),
          content: TextField(
            controller: addressController,
            maxLines: 3,
            decoration: InputDecoration(hintText: "Type your address here"),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                if (addressController.text.trim().isNotEmpty) {
                  setState(() {
                    address = addressController.text.trim();
                  });
                  Navigator.pop(context);
                  makePayment(totalPrice.toString()); // Proceed to payment
                }
              },
              child: Text("Confirm"),
            ),
          ],
        );
      },
    );
  }



}
