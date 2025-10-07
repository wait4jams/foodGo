import 'package:firebase_core/firebase_core.dart';
import 'package:first_app/Admin/HomeAdminPage.dart';
import 'package:first_app/Admin/admin_logIn.dart';
import 'package:first_app/Admin/all_order.dart';
import 'package:first_app/Admin/manageUser.dart';
import 'package:first_app/Splash.dart';
import 'package:first_app/pages/DetailScreen.dart';
import 'package:first_app/pages/Login.dart';
import 'package:first_app/pages/bottonNav.dart';
import 'package:first_app/pages/homeScreen.dart';
import 'package:first_app/pages/onBoarding.dart';
import 'package:first_app/pages/profileScreen.dart';
import 'package:first_app/pages/signup.dart';
import 'package:first_app/pages/wallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

import 'firebase_options.dart';


void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  Stripe.publishableKey = 'pk_test_51RJEz01WELOTZsCDSh9Wf7mC7oCWxihkudJHKq46LTintD39nt6M7k4QhlmihBaom1T2L92hkGizYBPFD7McmWcV00AEcPavgJ';
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:SplashScreen(),
    );
  }
}
