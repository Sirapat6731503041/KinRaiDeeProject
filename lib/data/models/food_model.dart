// lib/data/models/food_model.dart

class FoodModel {
  final String id;
  final String name;
  final String category;
  final int calories;

  const FoodModel({
    required this.id,
    required this.name,
    required this.category,
    required this.calories,
  });
}

const List<FoodModel> mockFoods = [
  FoodModel(id: '1', name: 'Pad Krapow Moo', category: 'Rice', calories: 490),
  FoodModel(id: '2', name: 'Pad Thai', category: 'Noodle', calories: 520),
  FoodModel(id: '3', name: 'Som Tum', category: 'Salad', calories: 180),
  FoodModel(id: '4', name: 'Tom Yum Goong', category: 'Soup', calories: 210),
  FoodModel(id: '5', name: 'Green Curry', category: 'Rice', calories: 550),
  FoodModel(id: '6', name: 'Khao Man Gai', category: 'Rice', calories: 480),
  FoodModel(
    id: '7',
    name: 'KFC Fried Chicken',
    category: 'Fast Food',
    calories: 320,
  ),
  FoodModel(
    id: '8',
    name: 'Pizza Margherita',
    category: 'Fast Food',
    calories: 700,
  ),
  FoodModel(id: '9', name: 'Boat Noodles', category: 'Noodle', calories: 350),
  FoodModel(
    id: '10',
    name: 'Mango Sticky Rice',
    category: 'Dessert',
    calories: 430,
  ),
];
