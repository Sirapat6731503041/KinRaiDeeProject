import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // ฟอนต์สวยๆ
import 'package:kin_rai_dee/core/utils/app_router.dart';
import 'package:kin_rai_dee/features/home/providers/food_provider.dart';
// 👇 1. Import สมองตัวใหม่ (ThemeProvider) ที่เราเพิ่งสร้าง
import 'package:kin_rai_dee/features/home/providers/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const KinRaiDeeApp());
}

class KinRaiDeeApp extends StatelessWidget {
  const KinRaiDeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FoodProvider()),
        // 👇 2. เพิ่ม ThemeProvider เข้าไปในระบบ เพื่อให้แอปจำโหมดมืด/สว่างได้
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      // 👇 3. ใช้ Consumer ครอบ MaterialApp ไว้ เพื่อดักฟังการกดเปลี่ยนธีม
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp.router(
            title: 'Kin Rai Dee',
            debugShowCheckedModeBanner:
                false, // ป้าย Debug มุมขวาบนเกะกะ เอาออกซะ
            // ☀️ 4. โหมดสว่าง (Light Theme) - ค่าเดิมของน้องที่ปรับแต่งนิดหน่อย
            theme: ThemeData(
              brightness: Brightness.light,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.orange,
                brightness: Brightness.light,
              ),
              useMaterial3: true,
              scaffoldBackgroundColor: const Color(0xFFF9F9F9),
              textTheme: GoogleFonts.kanitTextTheme(
                ThemeData.light().textTheme,
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
              floatingActionButtonTheme: const FloatingActionButtonThemeData(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
            ),

            // 🌙 5. โหมดมืด (Dark Theme) - โทนเทาดำ ตัดกับสีส้ม!
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.orange,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
              scaffoldBackgroundColor: const Color(
                0xFF1A1A2E,
              ), // สีพื้นหลังเข้มๆ
              textTheme: GoogleFonts.kanitTextTheme(ThemeData.dark().textTheme),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(
                  0xFF16213E,
                ), // สีแถบบนเข้มกว่าพื้นหลังนิดนึง
                foregroundColor: Colors.orange,
              ),
              cardColor: const Color(0xFF16213E), // สีการ์ดตอนโหมดมืด
              floatingActionButtonTheme: const FloatingActionButtonThemeData(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
            ),

            // 👇 6. สั่งให้แอปเปลี่ยนโหมดตามค่าปุ่มที่ผู้ใช้กด
            themeMode: themeProvider.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,

            // เชื่อมต่อกับ Router ที่เราสร้างไว้
            routerConfig: appRouter,
          );
        },
      ),
    );
  }
}
