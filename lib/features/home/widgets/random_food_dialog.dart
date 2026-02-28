// lib/features/home/widgets/random_food_dialog.dart

import 'dart:async';
import 'dart:math';
import 'dart:convert'; // 👇 เพิ่ม Import สำคัญเพื่อแกะรหัสรูปภาพ
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kin_rai_dee/data/models/food_model.dart';

class RandomFoodDialog extends StatefulWidget {
  final List<FoodModel> foods;
  final FoodModel finalFood;

  const RandomFoodDialog({
    super.key,
    required this.foods,
    required this.finalFood,
  });

  @override
  State<RandomFoodDialog> createState() => _RandomFoodDialogState();
}

class _RandomFoodDialogState extends State<RandomFoodDialog>
    with SingleTickerProviderStateMixin {
  late Timer _timer;
  int _currentIndex = 0;
  bool _isSpinning = true;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );

    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        _currentIndex = Random().nextInt(widget.foods.length);
      });
    });

    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        _timer.cancel();
        setState(() {
          _isSpinning = false;
        });
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    if (_timer.isActive) _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentDisplayFood = _isSpinning
        ? widget.foods[_currentIndex]
        : widget.finalFood;

    // ฟังก์ชันสร้างรูปสำหรับแอนิเมชัน
    Widget buildAnimatedImage() {
      // 👇 ถ้ามีข้อมูลรูป
      if (currentDisplayFood.imageBase64 != null) {
        return ClipRRect(
          // บังคับให้รูปมีมุมโค้ง
          borderRadius: BorderRadius.circular(50), // ทำให้รูปเป็นวงกลมยักษ์
          child: Image.memory(
            base64Decode(currentDisplayFood.imageBase64!),
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),
        );
      } else {
        // 👇 ถ้าไม่มีรูป ให้โชว์ไอคอนสีเทาเหมือนเดิม
        return Icon(
          Icons.restaurant,
          size: 80,
          color: _isSpinning ? Colors.grey[300] : Colors.orange,
        );
      }
    }

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _isSpinning ? '🎲 กำลังสุ่ม...' : '🎉 วันนี้กินนี่แหละ! 🎉',
              style: GoogleFonts.kanit(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: _isSpinning ? Colors.grey[700] : Colors.orange,
              ),
            ),
            const SizedBox(height: 24),

            ScaleTransition(
              scale: _isSpinning
                  ? const AlwaysStoppedAnimation(1.0)
                  : _scaleAnimation,
              child: Column(
                children: [
                  // เรียกใช้ฟังก์ชันสร้างรูปแอนิเมชัน
                  buildAnimatedImage(),
                  const SizedBox(height: 16),
                  Text(
                    currentDisplayFood.name,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.kanit(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${currentDisplayFood.category} • ${currentDisplayFood.calories} kcal',
                    style: GoogleFonts.kanit(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            if (!_isSpinning)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(context, widget.finalFood),
                child: Text(
                  'ดูรายละเอียด',
                  style: GoogleFonts.kanit(fontSize: 18, color: Colors.white),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
