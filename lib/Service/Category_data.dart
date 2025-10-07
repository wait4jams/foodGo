import 'package:first_app/models/Category_Model.dart';

List<CategoryModels> getCategories(){

  List<CategoryModels>category=[];
  CategoryModels categoryModels=new CategoryModels();

  categoryModels.name='Pizza';
  categoryModels.image='assets/images/pizza.png';
  category.add(categoryModels);
  categoryModels=new CategoryModels();

  categoryModels.name='Burger';
  categoryModels.image='assets/images/burger.png';
  category.add(categoryModels);
  categoryModels=new CategoryModels();

  categoryModels.name='Chinese';
  categoryModels.image='assets/images/chinese.png';
  category.add(categoryModels);
  categoryModels=new CategoryModels();

  categoryModels.name='Mexican';
  categoryModels.image='assets/images/tacos.png';
  category.add(categoryModels);
  categoryModels=new CategoryModels();

  return category;
}