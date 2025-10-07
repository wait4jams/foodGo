import 'package:first_app/Admin/admin_logIn.dart';
import 'package:first_app/UiHelper/UiHelper.dart';
import 'package:first_app/pages/Login.dart';
import 'package:first_app/pages/homeScreen.dart';
import 'package:flutter/material.dart';

import 'bottonNav.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Container(
          child: Column(
            children: [
              Image.asset("assets/images/onboard.png",fit:BoxFit.cover,),
              SizedBox(height: 20,),
              Text("The Fastest \n Food Delivery",
                textAlign: TextAlign.center,
              style: UiHelper.CustomHeadingText(),
              ),
              SizedBox(height: 15,),
              Text('Craving something delicious?\norder now and get your favorites\n deliver fast!',
                textAlign: TextAlign.center,
                style: UiHelper.CustomSubText(),
              ),
              SizedBox(height: 20,),
              GestureDetector(
                onTap: (){
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: Card(
                  elevation: 12,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    width: MediaQuery.of(context).size.width/2,
                    height: MediaQuery.of(context).size.height*0.06,
                    decoration: BoxDecoration(
                      color: Color(0xff8c592a),
                      borderRadius: BorderRadius.circular(5)
                    ),
                    child: InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder:(context)=>LoginScreen()));
                      },
                      child: Text('Get Started',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold,fontFamily: "bold"),),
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
