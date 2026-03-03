// lib/features/home/widgets/food_card.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kin_rai_dee/data/models/food_model.dart';

class FoodCard extends StatelessWidget {
  final FoodModel food;
  final VoidCallback? onTap;

  const FoodCard({super.key, required this.food, this.onTap});

  @override
  Widget build(BuildContext context) {
    // 👇 เช็คว่าตอนนี้เปิดโหมดมืดอยู่ไหม
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Widget buildImage() {
      if (food.imageBase64 != null) {
        return Image.memory(
          base64Decode(food.imageBase64!),
          fit: BoxFit.cover,
          width: double.infinity,
          height: 120,
        );
      } else {
        return Container(
          width: double.infinity,
          height: 120,
          // 💡 ถ้าโหมดมืด ให้กล่องใส่รูปที่ไม่มีรูปเป็นสีเทาเข้ม กลืนไปกับการ์ด
          color: isDark ? const Color(0xFF2A2A40) : Colors.grey[300],
          child: Icon(
            Icons.fastfood,
            size: 50,
            // 💡 ไอคอนก็ปรับสีให้อ่อนลงในโหมดมืด
            color: isDark ? Colors.white38 : Colors.grey,
          ),
        );
      }
    }

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildImage(),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: GoogleFonts.kanit(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      // 💡 เปลี่ยนสีชื่ออาหารให้เห็นชัดในโหมดมืด
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              food.category,
                              style: GoogleFonts.kanit(
                                fontSize: 12,
                                color: Colors.orange,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '${food.calories} kcal',
                              style: GoogleFonts.kanit(
                                fontSize: 12,
                                // 💡 ปรับสีแคลอรีให้กลมกลืน
                                color: isDark
                                    ? Colors.white54
                                    : Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton.icon(
                        onPressed: onTap,
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        icon: const Icon(
                          Icons.arrow_circle_right_outlined,
                          size: 16,
                          color: Colors.orange,
                        ),
                        label: Text(
                          'View',
                          style: GoogleFonts.kanit(
                            fontSize: 13,
                            color: Colors.orange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
