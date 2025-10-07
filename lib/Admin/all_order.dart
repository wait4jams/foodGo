import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:first_app/Service/database.dart';
import 'package:first_app/UiHelper/UiHelper.dart';
import 'package:flutter/material.dart';

class AllOrder extends StatefulWidget {
  const AllOrder({super.key});

  @override
  State<AllOrder> createState() => _AllOrderState();
}

class _AllOrderState extends State<AllOrder> {
  Stream? orderStream;

  @override
  void initState() {
    super.initState();
    getOnTheLoad();
  }

  getOnTheLoad() async {
    orderStream = await DataBaseMethods().getAdminOrder();
    setState(() {});
  }

  Widget _buildOrderList() {
    return orderStream == null
        ? Center(child: CircularProgressIndicator())
        : StreamBuilder(
      stream: orderStream,
      builder: (context, AsyncSnapshot snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (!snapshot.hasData || snapshot.data.docs.isEmpty) {
          return Center(child: Text("No orders found."));
        } else if (snapshot.hasError) {
          return Center(child: Text("Error loading orders"));
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: snapshot.data.docs.length,
          itemBuilder: (context, index) {
            DocumentSnapshot ds = snapshot.data.docs[index];
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Material(
                elevation: 5,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.location_on_outlined,
                              color: Color(0xffef2b39)),
                          SizedBox(width: 10),
                          Flexible(
                            child: Text(ds['address'],
                                style: UiHelper.CustomSubText()),
                          ),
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
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(ds['FoodName'],
                                    style: UiHelper.PizzaTextstyle()),
                                SizedBox(height: 5),
                                Row(
                                  children: [
                                    Icon(Icons.production_quantity_limits_rounded,
                                        color: Color(0xffef2b39)),
                                    SizedBox(width: 5),
                                    Text(ds["Quantity"],
                                        style: UiHelper.PizzaPrizestyle()),
                                    Spacer(),
                                    Icon(Icons.monetization_on,
                                        color: Color(0xffef2b39)),
                                    SizedBox(width: 5),
                                    Text(ds["Total"],
                                        style: UiHelper.PizzaPrizestyle()),
                                  ],
                                ),
                                SizedBox(height: 5,),
                                Row(
                                  children: [
                                    Icon(Icons.person,color: Color(0xffef2b39),),
                                    Text(ds["Name"],style: UiHelper.PizzaPrizestyle(),)
                                  ],
                                ),
                                SizedBox(height: 5,),
                                Row(
                                  children: [
                                    Icon(Icons.mail,color: Color(0xffef2b39),),
                                    Text(ds["Email"],style: UiHelper.PizzaPrizestyle(),)
                                  ],
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "${ds["Status"]}!!",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Color(0xffef2b39),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 5),
                                GestureDetector(
                                  onTap: ()async{
                                    await DataBaseMethods().updateAdminOrder(ds.id);
                                    await DataBaseMethods().updateUserOrder(ds["Id"],ds.id);
                                  },
                                  child: Container(
                                    height: 100,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10)
                                    ),
                                    child: Center(child: Text("Delivered",style: UiHelper.WhiteTextFieldStyle(),)),
                                  ),
                                ),
                                SizedBox(height: 10),

                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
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
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Color(0xffef2b39),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(Icons.arrow_back_ios_rounded,
                          color: Colors.white),
                    ),
                  ),
                  SizedBox(width: MediaQuery.of(context).size.width / 5.5),
                  Text("All Orders", style: UiHelper.CustomHeadingText()),
                ],
              ),
            ),
            SizedBox(height: 30),
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Color(0xffececf8),
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.all(10),
                child: _buildOrderList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:first_app/Service/database.dart';
// import 'package:first_app/UiHelper/UiHelper.dart';
// import 'package:flutter/material.dart';
//
// class AllOrder extends StatefulWidget {
//   const AllOrder({super.key});
//
//   @override
//   State<AllOrder> createState() => _AllOrderState();
// }
//
// class _AllOrderState extends State<AllOrder> {
//   Stream? orderStream;
//
//   @override
//   void initState() {
//     super.initState();
//     getOnTheLoad();
//   }
//
//   getOnTheLoad() async {
//     orderStream = await DataBaseMethods().getAdminOrder();
//     setState(() {});
//   }
//
//   Widget _buildOrderList() {
//     return orderStream == null
//         ? Center(child: CircularProgressIndicator())
//         : StreamBuilder(
//       stream: orderStream,
//       builder: (context, AsyncSnapshot snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         } else if (!snapshot.hasData || snapshot.data.docs.isEmpty) {
//           return Center(child: Text("No orders found."));
//         } else if (snapshot.hasError) {
//           return Center(child: Text("Error loading orders"));
//         }
//
//         return ListView.builder(
//           padding: EdgeInsets.zero,
//           itemCount: snapshot.data.docs.length,
//           itemBuilder: (context, index) {
//             DocumentSnapshot ds = snapshot.data.docs[index];
//             return Container(
//               margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//               child: Material(
//                 elevation: 5,
//                 borderRadius: BorderRadius.circular(10),
//                 child: Container(
//                   padding: EdgeInsets.all(15),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Column(
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(Icons.location_on_outlined,
//                               color: Color(0xffef2b39)),
//                           SizedBox(width: 10),
//                           Flexible(
//                             child: Text(ds['address'],
//                                 style: UiHelper.CustomSubText()),
//                           ),
//                         ],
//                       ),
//                       Divider(),
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Image.asset(
//                             ds['FoodImage'],
//                             height: 120,
//                             width: 120,
//                             fit: BoxFit.cover,
//                           ),
//                           SizedBox(width: 20),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment:
//                               CrossAxisAlignment.start,
//                               children: [
//                                 Text(ds['FoodName'],
//                                     style: UiHelper.PizzaTextstyle()),
//                                 SizedBox(height: 5),
//                                 Row(
//                                   children: [
//                                     Icon(Icons.production_quantity_limits_rounded,
//                                         color: Color(0xffef2b39)),
//                                     SizedBox(width: 5),
//                                     Text(ds["Quantity"],
//                                         style: UiHelper.PizzaPrizestyle()),
//                                     Spacer(),
//                                     Icon(Icons.monetization_on,
//                                         color: Color(0xffef2b39)),
//                                     SizedBox(width: 5),
//                                     Text(ds["Total"],
//                                         style: UiHelper.PizzaPrizestyle()),
//                                   ],
//                                 ),
//                                 SizedBox(height: 10),
//                                 Text(
//                                   "${ds["Status"]}!!",
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     color: Color(0xffef2b39),
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         margin: EdgeInsets.only(top: 40),
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(left: 20),
//               child: Row(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.pop(context);
//                     },
//                     child: Container(
//                       padding: EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         color: Color(0xffef2b39),
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                       child: Icon(Icons.arrow_back_ios_rounded,
//                           color: Colors.white),
//                     ),
//                   ),
//                   SizedBox(width: MediaQuery.of(context).size.width / 5.5),
//                   Text("All Orders", style: UiHelper.CustomHeadingText()),
//                 ],
//               ),
//             ),
//             SizedBox(height: 30),
//             Expanded(
//               child: Container(
//                 width: MediaQuery.of(context).size.width,
//                 decoration: BoxDecoration(
//                   color: Color(0xffececf8),
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 padding: EdgeInsets.all(10),
//                 child: _buildOrderList(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

