import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:first_app/pages/homeScreen.dart';
import 'package:first_app/pages/orderScreen.dart';
import 'package:first_app/pages/profileScreen.dart';
import 'package:first_app/pages/wallet.dart';
import 'package:flutter/material.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  late List<Widget>pages;
  late HomeScreen homePage;
  late OrderScreen orderPage;
  late WalletScreen walletPage;
  late ProfileScreen profilePage;
  int currentIndex=0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    homePage=HomeScreen();
    orderPage=OrderScreen();
    walletPage=WalletScreen();
    profilePage=ProfileScreen();
    pages=[homePage,orderPage,walletPage,profilePage];

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        onTap: (index){
          setState(() {
            currentIndex=index;
          });
        },
        animationDuration: Duration(milliseconds: 500),
          height: 60,
          color: Colors.black,
          backgroundColor: Colors.white,
          items: <Widget>[
            Icon(Icons.home, size: 30,color: Colors.white,),
            Icon(Icons.shopping_bag, size: 30,color: Colors.white),
            Icon(Icons.wallet, size: 30,color: Colors.white),
            Icon(Icons.person, size: 30,color: Colors.white),
          ],
      ),
    );
  }
}
