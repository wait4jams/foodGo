import 'package:first_app/models/burgerModel.dart';
import 'package:first_app/models/pizzaModel.dart';

List<BurgerModel> getBurger(){
  List<BurgerModel> burger=[];
  BurgerModel burgermodel=new BurgerModel();

  burgermodel.name="Veg Burger";
  burgermodel.image='assets/images/burger1.png';
  burgermodel.price="50";
  burgermodel.description="";
  burger.add(burgermodel);
  burgermodel=new BurgerModel();

  burgermodel.name="Chicken Burger";
  burgermodel.image='assets/images/burger2.png';
  burgermodel.price="90";
  burger.add(burgermodel);
  burgermodel=new BurgerModel();

  burgermodel.name="Veg Burger";
  burgermodel.image='assets/images/burger1.png';
  burgermodel.price="50";
  burger.add(burgermodel);
  burgermodel=new BurgerModel();

  burgermodel.name="Cheese Burger";
  burgermodel.image='assets/images/burger2.png';
  burgermodel.price="80";
  burger.add(burgermodel);
  burgermodel=new BurgerModel();

  burgermodel.name="Veg Burger";
  burgermodel.image='assets/images/burger1.png';
  burgermodel.price="50";
  burger.add(burgermodel);
  burgermodel=new BurgerModel();

  burgermodel.name="Chicken Burger";
  burgermodel.image='assets/images/burger2.png';
  burgermodel.price="90";
  burger.add(burgermodel);
  burgermodel=new BurgerModel();

  burgermodel.name="Veg Burger";
  burgermodel.image='assets/images/burger1.png';
  burgermodel.price="50";
  burger.add(burgermodel);
  burgermodel=new BurgerModel();

  burgermodel.name="Cheese Burger";
  burgermodel.image='assets/images/burger2.png';
  burgermodel.price="80";
  burger.add(burgermodel);
  burgermodel=new BurgerModel();



  return burger;
}