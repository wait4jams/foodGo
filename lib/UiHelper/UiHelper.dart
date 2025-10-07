import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UiHelper{
  static TextStyle CustomHeadingText(){
    return TextStyle(
      color: Colors.black,
      fontFamily: "bold",
      fontSize: 30,
      fontWeight: FontWeight.bold
    );
  }
  static TextStyle CustomSubText(){
    return TextStyle(
        color: Colors.black,
        fontFamily: "regular",
        fontSize: 19,
        fontWeight: FontWeight.normal
    );

  }
  static TextStyle WhiteTextFieldStyle() {
    return TextStyle(
        color: Colors.white,
        fontFamily: "bold",
        fontSize: 18,
        fontWeight: FontWeight.bold
    );
  }
  static TextStyle PizzaTextstyle() {
    return TextStyle(
        color: Colors.black,
        fontFamily: "bold",
        fontSize: 20,
        fontWeight: FontWeight.bold
    );
  }
  static TextStyle PizzaPrizestyle() {
    return TextStyle(
        color: Colors.black54,
        fontFamily: "bold",
        fontSize: 24,
        fontWeight: FontWeight.bold
    );
  }
}