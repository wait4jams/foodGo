import 'package:firebase_auth/firebase_auth.dart';
import 'package:first_app/Admin/admin_logIn.dart';
import 'package:first_app/Service/database.dart';
import 'package:first_app/Service/shared_pref.dart';
import 'package:first_app/UiHelper/UiHelper.dart';
import 'package:first_app/pages/ButtonScreen.dart';
import 'package:first_app/pages/Login.dart';
import 'package:first_app/pages/bottonNav.dart';
import 'package:flutter/material.dart';
import 'package:random_string/random_string.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  String email='',password='',name='';
  TextEditingController nameController=TextEditingController();
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
  registration() async {
    if (nameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        passwordController.text.isNotEmpty) {
      try {
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim());

        String id = randomAlphaNumeric(10);
        Map<String, dynamic> userInfoMap = {
          "Name": nameController.text.trim(),
          "Email": emailController.text.trim(),
          "Id": id,
          "Wallet":"0"
        };
        await SharedPreferenceHelper().saveUserEmail(emailController.text);
        await SharedPreferenceHelper().saveUserName(nameController.text);
        await SharedPreferenceHelper().saveUserId(id);

        await DataBaseMethods().addUserDetails(userInfoMap, id);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text(
              "Registered Successfully",
              style: TextStyle(fontSize: 18, fontFamily: "bold"),
            ),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) =>LoginScreen()),
        );
      } on FirebaseAuthException catch (e) {
        String errorMessage;
        if (e.code == 'weak-password') {
          errorMessage = "The password provided is too weak.";
        } else if (e.code == 'email-already-in-use') {
          errorMessage = "An account already exists for that email.";
        } else if (e.code == 'invalid-email') {
          errorMessage = "The email address is not valid.";
        } else {
          errorMessage = "Registration failed. ${e.message}";
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.orangeAccent,
            content: Text(
              errorMessage,
              style: TextStyle(fontSize: 18, fontFamily: "bold"),
            ),
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text(
            "Please fill all fields",
            style: TextStyle(fontSize: 18, fontFamily: "bold"),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Stack(
          children: [
            Container(
              height:  MediaQuery.of(context).size.height/2.8,
              padding: EdgeInsets.only(top: 30),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(bottomRight: Radius.circular(40),bottomLeft: Radius.circular(40)),
                    color: Color(0xffffefbf)
                ),
                child: Column(
                  children: [
                    Image.asset('assets/images/pan.png',
                    height:  MediaQuery.of(context).size.height/5.5,
                      width: MediaQuery.of(context).size.width/1.7,
                      fit: BoxFit.contain,
                    ),
                    Image.asset('assets/images/logo.png',
                    height: 50,
                    width: 150,
                      fit: BoxFit.cover,

                    ),
                  ],
                ),
            ),
            Container(

              margin: EdgeInsets.only(top: MediaQuery.of(context).size.height/3.5,left: 20,right: 20),
              child: Material(
                elevation: 3,
                  borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: EdgeInsets.only(right: 20,left: 20),
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height/1.5,
                  decoration: BoxDecoration(
                    color: Colors.white,
                      borderRadius: BorderRadius.circular(20)
                  ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20,),
                    Center(child: Text("SignUp",style: UiHelper.CustomHeadingText(),)),
                    SizedBox(height: 15,),
                    Text('Name',style: UiHelper.PizzaPrizestyle(),),
                    SizedBox(height: 5,),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xffececf8),
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child: TextField(
                        controller: nameController,
                        decoration: InputDecoration(
                          hintText: 'Enter Name',
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.person)
                        ),
                      ),

                    ),
                    SizedBox(height: 15,),
                    Text('Email',style: UiHelper.PizzaPrizestyle(),),
                    SizedBox(height: 5,),
                    Container(
                      decoration: BoxDecoration(
                          color: Color(0xffececf8),
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: TextField(
                        controller: emailController,
                        decoration: InputDecoration(
                            hintText: 'Enter Email',
                            border: InputBorder.none,
                            prefixIcon: Icon(Icons.email)
                        ),
                      ),

                    ),
                    SizedBox(height: 15,),
                    Text('Password',style: UiHelper.PizzaPrizestyle(),),
                    SizedBox(height: 5,),
                    Container(
                      decoration: BoxDecoration(
                          color: Color(0xffececf8),
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: TextField(
                        obscureText: true,
                        controller: passwordController,
                        decoration: InputDecoration(
                            hintText: 'Enter Password',
                            border: InputBorder.none,
                            prefixIcon: Icon(Icons.password)
                        ),
                      ),

                    ),
                    SizedBox(height: 15,),
                    Center(
                      child:
                      Container(
                        height: 50,
                        width: 200,
                        decoration: BoxDecoration(
                          color: Color(0xffef2b39),
                          borderRadius: BorderRadius.circular(20)
                        ),
                        child: GestureDetector(
                            onTap: (){
                              registration();
                              }, child: Center(child: Text('Sign Up',style: UiHelper.WhiteTextFieldStyle(),))),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Row(
                      children: [
                        Text("Already Have an Account?",style:TextStyle(fontSize: 18,fontFamily: "normal",fontWeight: FontWeight.normal,color: Colors.black38),),
                        InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                            },
                            child: Text("LogIn",style:TextStyle(fontSize: 16,fontFamily: "bold",fontWeight: FontWeight.bold,color: Colors.black),))
                      ],
                    )
                  ],
                ),
                ),
              ),
            )


          ],
        ),
      ),
    );
  }
}
