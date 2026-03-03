import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false; // ค่าเริ่มต้นคือโหมดสว่าง

  bool get isDarkMode => _isDarkMode;

  ThemeProvider() {
    _loadTheme(); // โหลดค่าที่เคยเซฟไว้ตอนเปิดแอป
  }

  // ฟังก์ชันสำหรับสลับโหมด
  void toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners(); // สั่งให้ทั้งแอปเปลี่ยนสี

    // เซฟค่าลงเครื่อง
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_dark_mode', _isDarkMode);
  }

  // ฟังก์ชันโหลดค่าจากเครื่อง
  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('is_dark_mode') ?? false;
    notifyListeners();
  }
}
