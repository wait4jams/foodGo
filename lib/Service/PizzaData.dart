import 'package:first_app/models/pizzaModel.dart';

List<PizzaModel> getPizza(){
  List<PizzaModel> pizza=[];
  PizzaModel pizzamodel=new PizzaModel();

  pizzamodel.name="Chese Pizza";
  pizzamodel.image='assets/images/pizza1.png';
  pizzamodel.price="50";
  pizza.add(pizzamodel);
  pizzamodel=new PizzaModel();

  pizzamodel.name="Paneer Pizza";
  pizzamodel.image='assets/images/paneer.png';
  pizzamodel.price="70";
  pizza.add(pizzamodel);
  pizzamodel=new PizzaModel();

  pizzamodel.name="Margherita";
  pizzamodel.image='assets/images/pizza3.png';
  pizzamodel.price="80";
  pizza.add(pizzamodel);
  pizzamodel=new PizzaModel();

  pizzamodel.name="Veg Pizza";
  pizzamodel.image='assets/images/pizza4.png';
  pizzamodel.price="40";
  pizza.add(pizzamodel);
  pizzamodel=new PizzaModel();

  pizzamodel.name="Chese Pizza";
  pizzamodel.image='assets/images/pizza1.png';
  pizzamodel.price="50";
  pizza.add(pizzamodel);
  pizzamodel=new PizzaModel();

  pizzamodel.name="Paneer Pizza";
  pizzamodel.image='assets/images/paneer.png';
  pizzamodel.price="70";
  pizza.add(pizzamodel);
  pizzamodel=new PizzaModel();

  pizzamodel.name="Margherita";
  pizzamodel.image='assets/images/pizza3.png';
  pizzamodel.price="80";
  pizza.add(pizzamodel);
  pizzamodel=new PizzaModel();

  pizzamodel.name="Veg Pizza";
  pizzamodel.image='assets/images/pizza4.png';
  pizzamodel.price="40";
  pizza.add(pizzamodel);
  pizzamodel=new PizzaModel();

  return pizza;
}