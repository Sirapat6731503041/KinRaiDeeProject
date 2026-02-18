import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // ฟอนต์สวยๆ
import 'package:kin_rai_dee/core/utils/app_router.dart';
import 'package:kin_rai_dee/features/home/providers/food_provider.dart';
import 'package:provider/provider.dart';

// Import router ที่เราเพิ่งแก้ไปเมื่อกี้

void main() {
  runApp(const KinRaiDeeApp());
}

class KinRaiDeeApp extends StatelessWidget {
  const KinRaiDeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // เดี๋ยวเราจะใส่ตัวจัดการข้อมูล (Provider) ตรงนี้ในอนาคต
        // ตอนนี้ปล่อยว่างไว้ก่อน หรือใส่ dummy ไว้กัน error
        ChangeNotifierProvider(create: (_) => FoodProvider()),
      ],
      child: MaterialApp.router(
        title: 'Kin Rai Dee',
        debugShowCheckedModeBanner: false, // ป้าย Debug มุมขวาบนเกะกะ เอาออกซะ
        // ตั้งค่า Theme สีส้ม ตามที่ออกแบบไว้
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
          useMaterial3: true,
          // ใช้ฟอนต์ Kanit ให้ดูทันสมัย
          textTheme: GoogleFonts.kanitTextTheme(),
        ),

        // เชื่อมต่อกับ Router ที่เราสร้างไว้
        routerConfig: appRouter,
      ),
    );
  }
}
