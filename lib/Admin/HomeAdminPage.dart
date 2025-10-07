import 'package:first_app/Admin/all_order.dart';
import 'package:first_app/Admin/manageUser.dart';
import 'package:flutter/material.dart';

import '../UiHelper/UiHelper.dart';

class HomeAdminPage extends StatefulWidget {
  const HomeAdminPage({super.key});

  @override
  State<HomeAdminPage> createState() => _HomeAdminPageState();
}

class _HomeAdminPageState extends State<HomeAdminPage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 40),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  // GestureDetector(
                  //   onTap: () {
                  //     Navigator.pop(context);
                  //   },
                  //   child: Container(
                  //     padding: EdgeInsets.all(8),
                  //     decoration: BoxDecoration(
                  //       color: Color(0xffef2b39),
                  //       borderRadius: BorderRadius.circular(30),
                  //     ),
                  //     child: Icon(Icons.arrow_back_ios_rounded,
                  //         color: Colors.white),
                  //   ),
                  // ),
                  SizedBox(width: MediaQuery.of(context).size.width / 5.5),
                  Text("Home Admin", style: UiHelper.CustomHeadingText()),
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
                  padding: EdgeInsets.all(5),
                  child:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.0,),
                      Container(
                        margin: EdgeInsets.only(left: 20,right: 20),
                        child: Material(
                          elevation: 3.0,
                            borderRadius: BorderRadius.circular(30),
                          child: Container(
                            padding: EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30)
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset("assets/images/delivery-man.png",
                                  height: 120,width: 120,fit: BoxFit.cover,),
                                Text("Manage \nOrders",style: UiHelper.CustomHeadingText(),),
                                Container(
                                  padding:  EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(30)
                                  ),
                                  child: GestureDetector(
                                      onTap: (){
                                        Navigator.push(context, MaterialPageRoute(builder: (context)=>AllOrder()));
                                      },
                                      child: Icon(Icons.arrow_forward_ios,color: Colors.white,)),
                                )
                              ],
                            ),

                          ),
                        ),
                      ),
                      SizedBox(height: 20.0,),
                      Container(
                        margin: EdgeInsets.only(left: 20,right: 20),
                        child: Material(
                          elevation: 3.0,
                          borderRadius: BorderRadius.circular(30),
                          child: Container(
                            padding: EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(30)
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset("assets/images/team.png",
                                  height: 120,width: 120,fit: BoxFit.cover,),
                                Text("Manage \nUsers",style: UiHelper.CustomHeadingText(),),
                                Container(
                                  padding:  EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(30)
                                  ),
                                  child: GestureDetector(
                                      onTap: (){
                                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ManageUserScreen()));
                                      },
                                      child: Icon(Icons.arrow_forward_ios,color: Colors.white,)),
                                )
                              ],
                            ),

                          ),
                        ),
                      ),
                    ],
                  )
              ),
            ),
          ],
        ),
      ),
    );
  }
}
