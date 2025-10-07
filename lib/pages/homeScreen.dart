import 'package:firebase_auth/firebase_auth.dart';
import 'package:first_app/Service/Category_data.dart';
import 'package:first_app/Service/PizzaData.dart';
import 'package:first_app/Service/burgerData.dart';
import 'package:first_app/Service/chineseData.dart';
import 'package:first_app/Service/mexicanData.dart';
import 'package:first_app/UiHelper/UiHelper.dart';
import 'package:first_app/models/Category_Model.dart';
import 'package:first_app/models/MexicanModel.dart';
import 'package:first_app/models/burgerModel.dart';
import 'package:first_app/models/chineseModel.dart';
import 'package:first_app/models/pizzaModel.dart';
import 'package:first_app/pages/DetailScreen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? userId;
  String? userName;
  String? userEmail;
  String? address;
  List<CategoryModels> categories=[];
  List<PizzaModel> pizza=[];
  List<BurgerModel>burger=[];
  List<ChineseModel>chinese=[];
  List<MexicanModel>mexican=[];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    categories=getCategories();
    pizza=getPizza();
    burger=getBurger();
    chinese=getChinese();
    mexican=getMexican();

    final user = FirebaseAuth.instance.currentUser;
    userId = user?.uid;
    userName = user?.displayName ?? 'Guest';
    userEmail = user?.email ?? 'guest@example.com';
    address=address??"";
  }
  String currentIndex='0';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: Container(
      margin: EdgeInsets.only(top: 40,),
      padding: EdgeInsets.only(left: 15,right: 15),
      child: Column(
    // mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Image.asset("assets/images/logo.png",height: 60,width: 140,fit: BoxFit.cover,),
      Text('order your favourite food',style: UiHelper.CustomSubText(),),
      SizedBox(height: 20,),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.only(left: 10),
              margin: EdgeInsets.only(right: 20),
              decoration: BoxDecoration(
                color: Color(0xFFececf8),
                borderRadius: BorderRadius.circular(10)
              ),
              child: TextField(

                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search Food Items....."
                ),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(right: 10),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Color(0xFFef2b39),
              borderRadius: BorderRadius.circular(5)
            ),
            child: Icon(Icons.search,color: Colors.white,size: 30,),
          )
        ],
      ),
      SizedBox(height: 20,),
      Container(
        height: 65,
        child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: categories.length,
            itemBuilder:(context,index){
          return CategoryTile(
            categories[index].name!,categories[index].image!,index.toString()

          );
        }),
      ),
      currentIndex=="0"?Expanded(
        child: Container(
          margin: EdgeInsets.only(right: 20),
          child: GridView.builder(
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            mainAxisSpacing: 10,
            childAspectRatio: 0.55,
            crossAxisSpacing: 10

          ),
           itemBuilder: (context,index){
           return FoodTile(pizza[index].name!,
               pizza[index].image!, pizza[index].price!);
           },
            itemCount: pizza.length,

          ),
        ),
      ): currentIndex=="1"?Expanded(
        child: Container(
          margin: EdgeInsets.only(right: 20),
          child: GridView.builder(
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                childAspectRatio: 0.55,
                crossAxisSpacing: 10

            ),
            itemBuilder: (context,index){
              return FoodTile(burger[index].name!, burger[index].image!, burger[index].price!);
            },
            itemCount: burger.length,

          ),
        ),
      ):currentIndex=="2"?Expanded(
        child: Container(
          margin: EdgeInsets.only(right: 20),
          child: GridView.builder(
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                childAspectRatio: 0.55,
                crossAxisSpacing: 10

            ),
            itemBuilder: (context,index){
              return FoodTile(chinese[index].name!, chinese[index].image!, chinese[index].price!);
            },
            itemCount: chinese.length,

          ),
        ),
      ):Expanded(
        child: Container(
          margin: EdgeInsets.only(right: 20),
          child: GridView.builder(
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                childAspectRatio: 0.55,
                crossAxisSpacing: 10

            ),
            itemBuilder: (context,index){
              return FoodTile(mexican[index].name!, mexican[index].image!, mexican[index].price!);
            },
            itemCount: mexican.length,

          ),
        ),
      )
    ],
      ),
    ),
    );
  }
  Widget FoodTile(String name,String image,String price){
    return Container(
      padding: EdgeInsets.only(left: 10,top: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black38),
        borderRadius: BorderRadius.circular(20)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(image,height: 130,width: 150,fit: BoxFit.fill,),
          SizedBox(height: 10,),
          Text(name,style: UiHelper.PizzaTextstyle(),textAlign: TextAlign.center,),
          Text("\$"+price,style: UiHelper.PizzaPrizestyle(),),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder:(context)=>DetailScreen(  image: image,
                    price: price,
                    name: name,
                   )));
                },
                child: Container(
                  height: 50,
                  width: 80,
                  child: Icon(Icons.arrow_forward,size: 30,color: Colors.white,),
                  decoration: BoxDecoration(
                    color: Color(0xffef2b39),
                    borderRadius: BorderRadius.only(topLeft:Radius.circular(30),bottomRight: Radius.circular(18))
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
  Widget CategoryTile(String name,String image,String categoryIndex){
    return GestureDetector(
        onTap: (){
          currentIndex=categoryIndex.toString();
          setState(() {

          });
        },
        child:Container(
          margin: EdgeInsets.only(right: 20,bottom: 10),
          child: Material(
            borderRadius: BorderRadius.circular(25),
            elevation: 3.0,
            child: Container(

              padding: EdgeInsets.only(left: 20,right: 20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: currentIndex==categoryIndex? Color(0xffef2b39):Color(0xFFececf8)
              ),
              child: Row(
                children: [
                  Image.asset(image,height: 40,width: 40,fit: BoxFit.cover,),
                  SizedBox(width: 10,),
                  Text(name,style: currentIndex==categoryIndex?UiHelper.WhiteTextFieldStyle():UiHelper.CustomSubText(),)
                ],
              ),
            ),
          ),
        )
    );
  }
}


