// lib/features/my_menu/screens/my_menu_screen.dart

import 'dart:convert'; // 👇 เพิ่ม Import สำคัญเพื่อแปลงรูป
import 'dart:io'; // 👇 เพิ่ม Import สำคัญเพื่อจัดการไฟล์รูปภาพ
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart'; // 👇 เพิ่ม Import สำคัญเพื่อเลือกรูป
import 'package:kin_rai_dee/data/models/food_model.dart';
import 'package:kin_rai_dee/features/home/providers/food_provider.dart';
import 'package:kin_rai_dee/features/home/widgets/food_card.dart';

class MyMenuScreen extends StatefulWidget {
  // 👇 เปลี่ยนเป็น StatefulWidget เพื่อจัดการค่ารูปภาพที่เลือก
  const MyMenuScreen({super.key});

  @override
  State<MyMenuScreen> createState() => _MyMenuScreenState();
}

class _MyMenuScreenState extends State<MyMenuScreen> {
  // ฟังก์ชันโชว์หน้าต่างเพิ่มอาหาร (Dialog)
  void _showAddFoodDialog(BuildContext context) {
    final nameController = TextEditingController();
    final categoryController = TextEditingController();
    final caloriesController = TextEditingController();

    // 👇 ตัวแปรเก็บข้อมูลรูปภาพที่เลือกไว้ (nullable)
    String? pickedImageBase64;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        // 👇 ห่อ StatefulBuilder รอบ Dialog เพื่อให้หน้าต่างอัปเดตตอนเลือกรูปได้
        builder: (dialogContext, setStateInDialog) {
          // ฟังก์ชันสำหรับกดเลือกรูป
          Future<void> pickImage() async {
            final picker = ImagePicker();
            // 📸 เปิดอัลบั้มรูป
            final XFile? image = await picker.pickImage(
              source: ImageSource.gallery,
              maxWidth: 500, // จำกัดความกว้างรูปไม่ให้ใหญ่เกินเครื่องระเบิด
            );

            if (image != null) {
              final bytes = await image
                  .readAsBytes(); // อ่านข้อมูลรูปภาพเป็นไฟล์ดิบ
              final base64String = base64Encode(
                bytes,
              ); // 👇 แปลงไฟล์ดิบเป็นข้อความ Base64

              // สั่งให้หน้าต่างอัปเดตเพื่อโชว์พรีวิวรูป
              setStateInDialog(() {
                pickedImageBase64 = base64String;
              });
            }
          }

          // ฟังก์ชันสร้างพรีวิวรูปในหน้าต่าง
          Widget buildImagePreview() {
            if (pickedImageBase64 != null) {
              return Stack(
                // ใช้ Stack เพื่อให้มีปุ่มลบรูปอยู่ด้านบน
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.memory(
                      base64Decode(pickedImageBase64!),
                      width: double.infinity,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: -5,
                    right: -5,
                    child: IconButton(
                      icon: const Icon(
                        Icons.cancel,
                        color: Colors.white,
                        size: 24,
                      ),
                      onPressed: () {
                        // กดลบรูปที่เลือก
                        setStateInDialog(() {
                          pickedImageBase64 = null;
                        });
                      },
                    ),
                  ),
                ],
              );
            } else {
              // ปุ่มวงกลมยักษ์ไว้กดเลือกรูป
              return GestureDetector(
                onTap: pickImage,
                child: Container(
                  width: double.infinity,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_a_photo,
                        size: 40,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'เพิ่มรูปอาหาร',
                        style: GoogleFonts.kanit(color: Colors.grey[500]),
                      ),
                    ],
                  ),
                ),
              );
            }
          }

          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text(
              'เพิ่มเมนูใหม่',
              style: GoogleFonts.kanit(fontWeight: FontWeight.bold),
            ),
            content: SingleChildScrollView(
              // 👇 เพิ่ม SingleChildScrollView รอบเนื้อหา เผื่อมือถือจอเล็กแล้วปุ่มเลือกรูปเด้งหลุด
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // เรียกใช้ส่วนพรีวิวรูป
                  buildImagePreview(),
                  const SizedBox(height: 16),

                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'ชื่ออาหาร (เช่น ชาบู)',
                      labelStyle: GoogleFonts.kanit(),
                    ),
                  ),
                  TextField(
                    controller: categoryController,
                    decoration: InputDecoration(
                      labelText: 'หมวดหมู่ (เช่น ต้ม, ทอด)',
                      labelStyle: GoogleFonts.kanit(),
                    ),
                  ),
                  TextField(
                    controller: caloriesController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'แคลอรี่ (ใส่เป็นตัวเลข)',
                      labelStyle: GoogleFonts.kanit(),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(
                  'ยกเลิก',
                  style: GoogleFonts.kanit(color: Colors.grey),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                onPressed: () {
                  final name = nameController.text.trim();
                  final category = categoryController.text.trim();
                  final calories = int.tryParse(caloriesController.text) ?? 0;

                  if (name.isEmpty || category.isEmpty) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      SnackBar(
                        content: Text(
                          'กรุณากรอกชื่อและหมวดหมู่',
                          style: GoogleFonts.kanit(),
                        ),
                      ),
                    );
                    return;
                  }

                  // สร้าง Object อาหารใหม่พร้อมข้อมูลรูปภาพ
                  final newFood = FoodModel(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: name,
                    category: category,
                    calories: calories,
                    imageBase64:
                        pickedImageBase64, // ส่งข้อมูลข้อความรูปภาพไปเซฟ!
                  );

                  context.read<FoodProvider>().addFood(newFood);
                  Navigator.pop(ctx);
                },
                child: Text(
                  'เพิ่มเลย!',
                  style: GoogleFonts.kanit(color: Colors.white),
                ),
              ),
            ],
          );
        },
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
                'ยังไม่มีเมนูอาหาร\nกดปุ่ม + ด้านล่างเพื่อเพิ่มเลย!',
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
                child: Dismissible(
                  key: Key(food.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    decoration: BoxDecoration(
                      color: Colors.red[400],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  onDismissed: (direction) {
                    context.read<FoodProvider>().deleteFood(food.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'ลบ ${food.name} แล้ว',
                          style: GoogleFonts.kanit(),
                        ),
                      ),
                    );
                  },
                  child: FoodCard(
                    food: food,
                    onTap: () => context.push('/detail/${food.id}'),
                  ),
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
