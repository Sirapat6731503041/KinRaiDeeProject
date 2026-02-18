// lib/features/my_menu/screens/my_menu_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kin_rai_dee/data/models/food_model.dart';
import 'package:kin_rai_dee/features/home/providers/food_provider.dart';
import 'package:kin_rai_dee/features/home/widgets/food_card.dart';

class MyMenuScreen extends StatelessWidget {
  const MyMenuScreen({super.key});

  void _showAddFoodDialog(BuildContext context) {
    final nameController = TextEditingController();
    final categoryController = TextEditingController();
    final caloriesController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'เพิ่มเมนูใหม่',
          style: GoogleFonts.kanit(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'ชื่ออาหาร',
                labelStyle: GoogleFonts.kanit(),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: categoryController,
              decoration: InputDecoration(
                labelText: 'หมวดหมู่ (เช่น Rice, Noodle)',
                labelStyle: GoogleFonts.kanit(),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: caloriesController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'แคลอรี่',
                labelStyle: GoogleFonts.kanit(),
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('ยกเลิก', style: GoogleFonts.kanit(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            onPressed: () {
              final name = nameController.text.trim();
              final category = categoryController.text.trim();
              final calories = int.tryParse(caloriesController.text) ?? 0;

              if (name.isEmpty || category.isEmpty) return;

              final newFood = FoodModel(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: name,
                category: category,
                calories: calories,
              );

              context.read<FoodProvider>().addFood(newFood);
              Navigator.pop(ctx);
            },
            child: Text('เพิ่ม', style: GoogleFonts.kanit(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'รายการอาหารทั้งหมด',
          style: GoogleFonts.kanit(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Consumer<FoodProvider>(
        builder: (context, provider, _) {
          if (provider.foods.isEmpty) {
            return Center(
              child: Text(
                'ยังไม่มีเมนูอาหาร\nกดปุ่ม + เพื่อเพิ่มเลย!',
                textAlign: TextAlign.center,
                style: GoogleFonts.kanit(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            itemCount: provider.foods.length,
            itemBuilder: (context, index) {
              final food = provider.foods[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Stack(
                  children: [
                    FoodCard(food: food),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () =>
                            context.read<FoodProvider>().deleteFood(food.id),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.red[400],
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(6),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddFoodDialog(context),
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
