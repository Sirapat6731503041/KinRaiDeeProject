// lib/features/home/providers/food_provider.dart

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:kin_rai_dee/data/models/food_model.dart';

class FoodProvider extends ChangeNotifier {
  final List<FoodModel> _foods = List.from(mockFoods);
  FoodModel? _selectedFood;

  List<FoodModel> get foods => _foods;
  FoodModel? get selectedFood => _selectedFood;

  void randomizeFood() {
    if (_foods.isEmpty) return;
    final random = Random();
    _selectedFood = _foods[random.nextInt(_foods.length)];
    notifyListeners();
  }

  void addFood(FoodModel food) {
    _foods.add(food);
    notifyListeners();
  }

  void deleteFood(String id) {
    _foods.removeWhere((food) => food.id == id);
    notifyListeners();
  }
}
