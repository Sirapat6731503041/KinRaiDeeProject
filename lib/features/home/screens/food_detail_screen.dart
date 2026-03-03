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
    // 👇 เช็คว่าตอนนี้เปิดโหมดมืดอยู่ไหม
    final isDark = Theme.of(context).brightness == Brightness.dark;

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

    Widget buildHeaderImage() {
      if (food.imageBase64 != null && food.imageBase64!.isNotEmpty) {
        return Image.memory(
          base64Decode(food.imageBase64!),
          width: double.infinity,
          height: 250,
          fit: BoxFit.cover,
        );
      } else if (food.imageUrl != null && food.imageUrl!.isNotEmpty) {
        return Image.network(
          food.imageUrl!,
          width: double.infinity,
          height: 250,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildFallbackImage(),
        );
      } else {
        return _buildFallbackImage();
      }
    }

    return Scaffold(
      // 💡 เอา backgroundColor: const Color(0xFFF9F9F9) ออกไปเลย เพื่อให้มันใช้สีพื้นหลังจาก Theme (Dark/Light) อัตโนมัติ
      appBar: AppBar(
        title: Text(
          food.name,
          style: GoogleFonts.kanit(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            // 💡 ให้สีตัวอักษรเปลี่ยนตาม Theme AppBar
          ),
        ),
        // 💡 เอา backgroundColor ออก เพื่อให้มันใช้สีจาก AppBarTheme ใน main.dart
        elevation: 0,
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
                      // 💡 เปลี่ยนสีชื่ออาหารให้เห็นชัดในโหมดมืด
                      color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.category_outlined,
                        size: 16,
                        color: isDark ? Colors.white54 : Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        food.category,
                        style: GoogleFonts.kanit(
                          fontSize: 14,
                          color: isDark ? Colors.white54 : Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(
                        Icons.local_fire_department_outlined,
                        size: 16,
                        color: isDark ? Colors.white54 : Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${food.calories} kcal',
                        style: GoogleFonts.kanit(
                          fontSize: 14,
                          color: isDark ? Colors.white54 : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Divider(
                    thickness: 1,
                    // 💡 เปลี่ยนสีเส้นคั่นให้กลมกลืน
                    color: isDark ? Colors.white12 : const Color(0xFFEEEEEE),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 20,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF6B35), // สีส้มเก็บไว้
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'ส่วนผสม / รายละเอียด',
                        style: GoogleFonts.kanit(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          // 💡 เปลี่ยนสีหัวข้อให้เข้ากับโหมด
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF1A1A2E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      // 💡 เปลี่ยนสีพื้นหลังกล่องข้อความ
                      color: isDark ? const Color(0xFF16213E) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        if (!isDark) // โหมดมืดไม่ต้องมีเงา จะได้ดูแบนๆ เท่ๆ
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                      ],
                    ),
                    child: Text(
                      food.description,
                      style: GoogleFonts.kanit(
                        fontSize: 15,
                        // 💡 เปลี่ยนสีตัวหนังสือในกล่อง
                        color: isDark
                            ? Colors.white70
                            : const Color(0xFF444444),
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
