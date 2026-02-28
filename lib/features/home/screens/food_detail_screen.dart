import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:kin_rai_dee/data/models/food_model.dart';
import 'package:kin_rai_dee/features/home/providers/food_provider.dart';

class FoodDetailScreen extends StatelessWidget {
  final String foodId;

  const FoodDetailScreen({super.key, required this.foodId});

  @override
  Widget build(BuildContext context) {
    final FoodModel? food = context
        .read<FoodProvider>()
        .foods
        .where((f) => f.id == foodId)
        .firstOrNull;

    if (food == null) {
      return Scaffold(
        body: Center(
          child: Text(
            'Food not found',
            style: GoogleFonts.kanit(fontSize: 18, color: Colors.grey),
          ),
        ),
      );
    }

    // 👇 ฟังก์ชันสร้างรูปภาพที่ฉลาดขึ้น
    Widget buildHeaderImage() {
      if (food.imageBase64 != null && food.imageBase64!.isNotEmpty) {
        // รูปจากการถ่ายกล้อง (Base64)
        return Image.memory(
          base64Decode(food.imageBase64!),
          width: double.infinity,
          height: 250,
          fit: BoxFit.cover,
        );
      } else if (food.imageUrl != null && food.imageUrl!.isNotEmpty) {
        // รูปจากลิงก์อินเทอร์เน็ต (URL)
        return Image.network(
          food.imageUrl!,
          width: double.infinity,
          height: 250,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildFallbackImage(),
        );
      } else {
        // ไม่มีรูปเลย โชว์ไอคอนส้ม
        return _buildFallbackImage();
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: Text(
          food.name,
          style: GoogleFonts.kanit(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFFFF6B35),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildHeaderImage(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: GoogleFonts.kanit(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.category_outlined,
                        size: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        food.category,
                        style: GoogleFonts.kanit(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Icon(
                        Icons.local_fire_department_outlined,
                        size: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${food.calories} kcal',
                        style: GoogleFonts.kanit(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Divider(thickness: 1, color: Color(0xFFEEEEEE)),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 20,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF6B35),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'ส่วนผสม / รายละเอียด',
                        style: GoogleFonts.kanit(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1A1A2E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      food.description, // 👇 เปลี่ยนมาดึงค่าจาก Model ตรงนี้!
                      style: GoogleFonts.kanit(
                        fontSize: 15,
                        color: const Color(0xFF444444),
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFallbackImage() {
    return Container(
      height: 250,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFF6B35), Color(0xFFFFB347)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Icon(Icons.fastfood, size: 120, color: Colors.white),
      ),
    );
  }
}
