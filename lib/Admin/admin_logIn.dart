import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:first_app/Admin/HomeAdminPage.dart';
import 'package:first_app/pages/bottonNav.dart';
import 'package:first_app/pages/homeScreen.dart';
import 'package:first_app/pages/signup.dart';
import 'package:flutter/material.dart';

import '../Service/shared_pref.dart';
import '../UiHelper/UiHelper.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<AdminLoginScreen> {
  String email='',password='',name='';
  TextEditingController nameController=TextEditingController();
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
  bool obscureText=true;
  login() async {
    if (emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      try {
        UserCredential credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );

        String uid = credential.user!.uid;
        print("Logged in user ID: $uid");

        // Save UID in SharedPreferences
        await SharedPreferenceHelper().saveUserId(uid);

        // Verify it was saved correctly
        String? savedId = await SharedPreferenceHelper().getUserId();
        print("Retrieved ID from SharedPreferences: $savedId");

        if (savedId == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text("Failed to save user ID!", style: TextStyle(fontSize: 18)),
            ),
          );
          return;
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text("Login Successful", style: TextStyle(fontSize: 18, fontFamily: "bold")),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => BottomNav()),
        );

      } on FirebaseAuthException catch (e) {
        String errorMessage;
        if (e.code == 'user-not-found') {
          errorMessage = "No user found with this email.";
        } else if (e.code == 'wrong-password') {
          errorMessage = "Incorrect password.";
        } else if (e.code == 'invalid-email') {
          errorMessage = "The email address is not valid.";
        } else {
          errorMessage = "Login failed. ${e.message}";
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.orangeAccent,
            content: Text(errorMessage, style: TextStyle(fontSize: 18, fontFamily: "bold")),
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text("Please enter both email and password", style: TextStyle(fontSize: 18, fontFamily: "bold")),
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
                  height: MediaQuery.of(context).size.height/1.85,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 30,),
                      Center(child: Text("Admin",style: UiHelper.CustomHeadingText(),)),
                      SizedBox(height: 30,),
                      Text('UserName',style: UiHelper.PizzaPrizestyle(),),
                      SizedBox(height: 5,),
                      Container(
                        decoration: BoxDecoration(
                            color: Color(0xffececf8),
                            borderRadius: BorderRadius.circular(10)
                        ),
                        child: TextField(
                          controller: nameController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                              suffixIcon: nameController.text.isNotEmpty?IconButton(onPressed: (){
                                setState(() {
                                  nameController.clear();
                                });
                              }, icon:Icon(Icons.clear)):SizedBox(width: 0,),
                              hintText: 'Enter userName',
                              border: InputBorder.none,
                              prefixIcon: Icon(Icons.person)
                          ),
                        ),

                      ),
                      SizedBox(height: 30,),
                      Text('Password',style: UiHelper.PizzaPrizestyle(),),
                      SizedBox(height: 5,),
                      Container(
                        decoration: BoxDecoration(
                            color: Color(0xffececf8),
                            borderRadius: BorderRadius.circular(10)
                        ),
                        child: TextField(
                          obscureText: obscureText,
                          controller: passwordController,
                          decoration: InputDecoration(
                              suffixIcon: passwordController.text.isNotEmpty
                                  ? IconButton(
                                icon: Icon(
                                  obscureText ? Icons.visibility_off : Icons.visibility,
                                ),
                                onPressed: () {
                                  setState(() {
                                    obscureText = !obscureText;
                                  });
                                },
                              )
                                  : null,
                              hintText: 'Enter Password',
                              border: InputBorder.none,
                              prefixIcon: Icon(Icons.password)
                          ),
                        ),

                      ),
                      SizedBox(height: 10,),
                      Align(
                          alignment: Alignment.topRight,
                          child: Text('Forget Password?',style: UiHelper.CustomSubText(),)),
                      SizedBox(height: 20,),
                      Center(
                        child:
                        Container(
                          height: 50,
                          width: 200,
                          decoration: BoxDecoration(
                              color: Color(0xffef2b39),
                              borderRadius: BorderRadius.circular(20)
                          ),
                          child: Center(child: InkWell(
                              onTap: (){
                              loginAdmin();
                              },
                              child: Text('Log In',style: UiHelper.WhiteTextFieldStyle(),))),
                        ),
                      ),
                      SizedBox(height: 20,),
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
  loginAdmin(){
    FirebaseFirestore.instance.collection("Admin").get().then((snapshot){
      snapshot.docs.forEach((result){
        if(result.data()['username']!=nameController.text.trim()){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text("UserName is Incorrect", style: TextStyle(fontSize: 18)),
            ),
          );
        }
        else  if(result.data()['password']!=passwordController.text.trim()){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text("Password is Incorrect", style: TextStyle(fontSize: 18)),
            ),
          );
        }
        else{
          Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeAdminPage()));
        }
      });
    });
  }
}
