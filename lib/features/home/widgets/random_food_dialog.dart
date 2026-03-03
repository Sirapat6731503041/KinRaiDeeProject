// lib/features/home/widgets/random_food_dialog.dart

import 'dart:async';
import 'dart:math';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// 👇 1. Import แพ็กเกจพลุกระดาษ 👇
import 'package:confetti/confetti.dart';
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

  // 👇 2. ตัวแปรควบคุมพลุ 👇
  late ConfettiController _confettiController;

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

    // 👇 3. ตั้งค่าพลุ (ยิงนาน 1 วินาที) 👇
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 1),
    );

    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (mounted) {
        setState(() {
          _currentIndex = Random().nextInt(widget.foods.length);
        });
      }
    });

    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        _timer.cancel();
        setState(() {
          _isSpinning = false;
        });
        _controller.forward();

        // 👇 4. 🎉 หยุดสุ่มปุ๊บ ยิงพลุปั๊บ! 🎉 👇
        _confettiController.play();
      }
    });
  }

  @override
  void dispose() {
    if (_timer.isActive) _timer.cancel();
    _controller.dispose();
    // 👇 5. คืนหน่วยความจำพลุ 👇
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentDisplayFood = _isSpinning
        ? widget.foods[_currentIndex]
        : widget.finalFood;

    // ฟังก์ชันสร้างรูปภาพ (เหมือนเดิม)
    Widget buildAnimatedImage() {
      if (currentDisplayFood.imageBase64 != null &&
          currentDisplayFood.imageBase64!.isNotEmpty) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Image.memory(
            base64Decode(currentDisplayFood.imageBase64!),
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),
        );
      } else if (currentDisplayFood.imageUrl != null &&
          currentDisplayFood.imageUrl!.isNotEmpty) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Image.network(
            currentDisplayFood.imageUrl!,
            width: 100,
            height: 100,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.restaurant, size: 80, color: Colors.orange),
          ),
        );
      } else {
        return Icon(
          Icons.restaurant,
          size: 80,
          color: _isSpinning ? Colors.grey[300] : Colors.orange,
        );
      }
    }

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      // 👇 6. ใช้ Stack เพื่อให้พลุยิงอยู่ด้านบนเนื้อหา 👇
      child: Stack(
        alignment: Alignment.topCenter, // ให้พลุเริ่มยิงจากด้านบนตรงกลาง
        children: [
          // เนื้อหา Dialog เดิม (ห่อด้วย Padding)
          Padding(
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
                        style: GoogleFonts.kanit(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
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
                      style: GoogleFonts.kanit(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // 👇 7. ตัวเสกพลุ (ConfettiWidget) Placing it here means it will be drawn over the content 👇
          if (!_isSpinning) // โชว์พลุเฉพาะตอนสุ่มเสร็จ
            ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2, // ⬇️ ยิงลงข้างล่าง (pi/2 คือ 90 องศา)
              maxBlastForce: 20, // ความแรงในการยิง
              minBlastForce: 5, // ความแรงขั้นต่ำ
              emissionFrequency: 0.05, // ความถี่ในการปล่อยเศษกระดาษ (0-1)
              numberOfParticles: 30, // จำนวนเศษกระดาษต่อการปล่อยหนึ่งครั้ง
              gravity: 0.2, // ความถ่วง (ยิ่งเยอะยิ่งร่วงไว)
              shouldLoop: false, // ไม่ต้องยิงวนซ้ำ (ยิงรอบเดียวพอ)
              colors: const [
                // สีของเศษกระดาษ (เอาสีส้มๆ ทองๆ)
                Colors.orange,
                Color(0xFFFFD700),
                Colors.yellow,
                Colors.white,
                Colors.deepOrange,
              ],
            ),
        ],
      ),
    );
  }
}
