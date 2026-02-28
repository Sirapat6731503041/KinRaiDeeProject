// lib/features/home/widgets/food_card.dart

import 'dart:convert'; // 👇 เพิ่ม Import สำคัญเพื่อแกะรหัสรูปภาพ
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kin_rai_dee/data/models/food_model.dart';

class FoodCard extends StatelessWidget {
  final FoodModel food;
  final VoidCallback? onTap;

  const FoodCard({super.key, required this.food, this.onTap});

  @override
  Widget build(BuildContext context) {
    // ฟังก์ชันสร้างส่วนแสดงรูปภาพ
    Widget buildImage() {
      // 👇 ถ้าอาหารจานนี้มีข้อมูลรูปภาพ
      if (food.imageBase64 != null) {
        return Image.memory(
          base64Decode(food.imageBase64!), // แกะรหัสข้อความเป็นรูป
          fit: BoxFit.cover, // ให้รูปขยายเต็มพื้นที่
          width: double.infinity,
          height: 120,
        );
      } else {
        // 👇 ถ้าไม่มีรูป ให้โชว์ไอคอนสีเทาเหมือนเดิม
        return Container(
          width: double.infinity,
          height: 120,
          color: Colors.grey[300],
          child: const Icon(Icons.fastfood, size: 50, color: Colors.grey),
        );
      }
    }

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias, // บังคับให้รูปมีมุมโค้งตาม Card
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // เรียกใช้ฟังก์ชันสร้างรูป
            buildImage(),

            // Food Details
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
                      color: Colors.black87,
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
                                color: Colors.grey[600],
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
