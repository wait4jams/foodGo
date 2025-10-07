import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:first_app/Service/database.dart';
import 'package:flutter/material.dart';

import '../UiHelper/UiHelper.dart';

class ManageUserScreen extends StatefulWidget {
  const ManageUserScreen({super.key});

  @override
  State<ManageUserScreen> createState() => _ManageUserScreenState();
}

class _ManageUserScreenState extends State<ManageUserScreen> {
  getOnTheLoad()async{
    await DataBaseMethods().getAllUsers();
    setState(() {

    });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getOnTheLoad();
  }


  Stream?userStream;
  Widget allUsers(){
    return StreamBuilder(stream: userStream, builder: (context,AsyncSnapshot snapshot){
      return snapshot.hasData?ListView.builder(
          itemCount: snapshot.data.docs.length,
          itemBuilder:(context,index){
            DocumentSnapshot ds=snapshot.data.docs[index];
            return    Container(
              margin: EdgeInsets.only(bottom: 15),
              child: Material(
                elevation: 3.0,
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  padding: EdgeInsets.all(10),
                  width: MediaQuery.of(context).size.width,
                  margin: EdgeInsets.only(left: 10,right: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.asset("assets/images/boy.jpg",height: 90,width: 90,fit: BoxFit.cover,)),
                          SizedBox(width: 20,),
                          Column(
                            crossAxisAlignment:CrossAxisAlignment.start ,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.person,color: Colors.red,),
                                  SizedBox(width: 10,),
                                  Text(ds["Name"],style: UiHelper.PizzaTextstyle(),),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(Icons.email,color: Colors.red,),
                                  SizedBox(width: 10,),
                                  Text(ds["Email"],style: UiHelper.CustomSubText(),),
                                ],
                              ),
                              SizedBox(height: 10,),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: 30,
                                width: 100,
                                child: Center(child: GestureDetector(
                                  onTap: ()async{
                                    await DataBaseMethods().deleteUser(ds["Id"]);
                                  },
                                    child: Text("Remove",style: UiHelper.WhiteTextFieldStyle(),))),

                              )
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            );
          } ):Container(
        child: Center(child: Text("No Data",style: UiHelper.CustomHeadingText(),)),
      );
    });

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
                  Text("Current Users", style: UiHelper.CustomHeadingText()),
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
                   height: MediaQuery.of(context).size.height/2,
                   child: allUsers(),
                 )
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
