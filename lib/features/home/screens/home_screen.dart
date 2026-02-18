// lib/features/home/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kin_rai_dee/data/models/food_model.dart';
import 'package:kin_rai_dee/features/home/widgets/food_card.dart';
import 'package:kin_rai_dee/features/home/providers/food_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _onRandomize(BuildContext context) {
    final provider = context.read<FoodProvider>();
    provider.randomizeFood();

    final food = provider.selectedFood;
    if (food != null) {
      _showRandomResultDialog(context, food);
    }
  }

  void _showRandomResultDialog(BuildContext context, FoodModel food) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          '🎉 วันนี้กิน...',
          style: GoogleFonts.kanit(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              food.name,
              style: GoogleFonts.kanit(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${food.category} • ${food.calories} kcal',
              style: GoogleFonts.kanit(fontSize: 14, color: Colors.grey[600]),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'OK',
              style: GoogleFonts.kanit(
                color: Colors.orange,
                fontWeight: FontWeight.w600,
              ),
            ),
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
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
            child: Column(
              children: [
                // ส่วนที่ 1: ต้อนรับ
                Text(
                  'หิวแล้วใช่ไหม?',
                  style: GoogleFonts.kanit(
                    fontSize: 24,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 32),

                // ส่วนที่ 2: ปุ่มสุ่มยักษ์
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

                // ส่วนที่ 3: เมนูแนะนำ
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Divider(),
                ),
                Text(
                  'เมนูแนะนำตอนนี้...',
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
          'Menu',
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
