import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:first_app/Service/database.dart';
import 'package:first_app/Service/shared_pref.dart';
import 'package:first_app/UiHelper/UiHelper.dart';
import 'package:flutter/material.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {


  @override
  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   final shouldReload = ModalRoute.of(context)?.settings.arguments as bool?;
  //   if (shouldReload == true) {
  //     getOnTheLoad(); // Refresh order stream
  //   }
  // }
  void initState() {
    super.initState();
    getOnTheLoad();
  }

  // Function to get user ID from SharedPreferences
  getTheSharedPref() async {
    id = await SharedPreferenceHelper().getUserId();
    debugPrint("User ID retrieved: $id"); // Debugging log
    if (id == null) {
      debugPrint("User ID not found in shared preferences.");
    }
    setState(() {});
  }

  // Function to load orders after retrieving user ID
  getOnTheLoad() async {
    await getTheSharedPref();  // Get the shared preferences and user ID
    if (id != null) {
      // Fetch the user's orders from Firestore as a Stream
      orderStream = await DataBaseMethods().getUserOrder(id!);
      setState(() {}); // Refresh the UI once the stream is set
    } else {
      debugPrint("User ID is null. Cannot fetch orders.");
      orderStream = Stream.empty(); // Empty stream if ID is null
      setState(() {}); // Refresh the UI
    }
  }


  String? id;
  Stream? orderStream;
  Widget allOrder() {
    return StreamBuilder(
      stream: orderStream,
      builder: (context, AsyncSnapshot snapShot) {
      return snapShot.hasData? ListView.builder(
        padding: EdgeInsets.zero,
          itemCount: snapShot.data.docs.length,
          itemBuilder: (context, index) {
            DocumentSnapshot ds = snapShot.data.docs[index];

            // Display each order in the list
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: Material(
                elevation: 5,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    children: [
                      SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.location_on_outlined, color: Color(0xffef2b39)),
                          SizedBox(width: 10),
                          Text(ds['address'], style: UiHelper.CustomSubText()),
                        ],
                      ),
                      Divider(),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            ds['FoodImage'],
                            height: 120,
                            width: 120,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(width: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(ds['FoodName'], style: UiHelper.PizzaTextstyle()),
                              SizedBox(height: 5),
                              Row(
                                children: [
                                  Icon(Icons.production_quantity_limits_rounded, color: Color(0xffef2b39)),
                                  SizedBox(width: 10),
                                  Text(ds["Quantity"], style: UiHelper.PizzaPrizestyle()),
                                  SizedBox(width: 30),
                                  Icon(Icons.monetization_on, color: Color(0xffef2b39)),
                                  SizedBox(width: 10),
                                  Text(ds["Total"], style: UiHelper.PizzaPrizestyle()),
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                ds["Status"] + "!!",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Color(0xffef2b39),
                                  fontFamily: "regular",
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ):Container(
        child: Text("No Data Found",style: UiHelper.CustomHeadingText(),),
      );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 40),
        child: Column(
          children: [
            Center(child: Text("Order", style: UiHelper.CustomHeadingText())),
            SizedBox(height: 10),
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Color(0xffececf8),
                  borderRadius: BorderRadius.circular(30),
                ),
                child:Column(
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height/1.5,
                      child: allOrder(),
                    )
                  ],
                ), // Display the orders
              ),
            ),
          ],
        ),
      ),
    );
  }
}
