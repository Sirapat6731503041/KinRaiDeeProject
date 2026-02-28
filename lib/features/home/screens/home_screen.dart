import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kin_rai_dee/data/models/food_model.dart';
import 'package:kin_rai_dee/features/home/widgets/food_card.dart';
import 'package:kin_rai_dee/features/home/providers/food_provider.dart';
import 'package:kin_rai_dee/features/home/widgets/random_food_dialog.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _onRandomize(BuildContext context) async {
    final provider = context.read<FoodProvider>();

    if (provider.foods.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'ไม่มีเมนูให้สุ่ม ไปเพิ่มเมนูก่อนนะ!',
            style: GoogleFonts.kanit(),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    provider.randomizeFood();
    final finalFood = provider.selectedFood;

    // 👇 ดักไว้กรณีที่เลือกหมวดหมู่นั้นแล้ว แต่ดันไม่มีอาหารเลย!
    if (finalFood == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'ไม่มีอาหารในหมวด "${provider.selectedCategory}" เลย!',
            style: GoogleFonts.kanit(),
          ),
          backgroundColor: Colors.orange[800],
        ),
      );
      return;
    }

    // ถ้ามีอาหาร ก็เด้งหน้าต่างสุ่มปกติ
    final result = await showDialog<FoodModel>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => RandomFoodDialog(
        foods: provider.foods
            .where(
              (f) =>
                  provider.selectedCategory == 'All' ||
                  f.category == provider.selectedCategory,
            )
            .toList(),
        finalFood: finalFood,
      ),
    );

    if (result != null && context.mounted) {
      context.push('/detail/${result.id}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Kin Rai Dee',
          style: GoogleFonts.kanit(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.orange,
        centerTitle: true,
        elevation: 2,
      ),
      body: Consumer<FoodProvider>(
        builder: (context, provider, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
            child: Column(
              children: [
                Text(
                  'วันนี้อยากกินแนวไหน?',
                  style: GoogleFonts.kanit(
                    fontSize: 20,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 16),

                // 👇 พระเอกของเรา! แถบเลือกหมวดหมู่ (Chips)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: provider.availableCategories.map((category) {
                    final isSelected = provider.selectedCategory == category;
                    return ChoiceChip(
                      label: Text(
                        category,
                        style: GoogleFonts.kanit(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: Colors.orange,
                      backgroundColor: Colors.grey[200],
                      onSelected: (selected) {
                        if (selected) {
                          provider.setCategory(category);
                        }
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 32),

                GestureDetector(
                  onTap: () => _onRandomize(context),
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.4),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.restaurant,
                      size: 80,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                Text(
                  'กดปุ่มเพื่อสุ่มมื้อเที่ยง!',
                  style: GoogleFonts.kanit(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Divider(),
                ),

                Text(
                  'เมนูล่าสุดที่สุ่มได้...',
                  style: GoogleFonts.kanit(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 16),

                if (provider.selectedFood != null)
                  FoodCard(
                    food: provider.selectedFood!,
                    onTap: () =>
                        context.push('/detail/${provider.selectedFood!.id}'),
                  )
                else if (provider.foods.isNotEmpty)
                  FoodCard(
                    food: provider.foods.first,
                    onTap: () =>
                        context.push('/detail/${provider.foods.first.id}'),
                  ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/menu'),
        backgroundColor: Colors.orange,
        icon: const Icon(Icons.restaurant_menu, color: Colors.white),
        label: Text(
          'My Menu',
          style: GoogleFonts.kanit(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
