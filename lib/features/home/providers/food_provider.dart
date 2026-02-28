import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:kin_rai_dee/data/models/food_model.dart';

class FoodProvider extends ChangeNotifier {
  List<FoodModel> _foods = [];
  FoodModel? _selectedFood;

  // 👇 เพิ่มตัวแปรจำว่าตอนนี้เลือกหมวดหมู่ไหนอยู่ (ค่าเริ่มต้นคือ 'All' = ทั้งหมด)
  String _selectedCategory = 'All';

  List<FoodModel> get foods => _foods;
  FoodModel? get selectedFood => _selectedFood;
  String get selectedCategory => _selectedCategory;

  // 👇 สร้างลิสต์หมวดหมู่แบบอัตโนมัติ (ดึงจากอาหารที่มีอยู่มาไม่ให้ซ้ำกัน)
  List<String> get availableCategories {
    final categories = _foods
        .map((f) => f.category)
        .where((c) => c.isNotEmpty)
        .toSet()
        .toList();
    categories.insert(0, 'All'); // เติม 'All' ไว้หน้าสุดเสมอ
    return categories;
  }

  FoodProvider() {
    _loadData();
  }

  // 👇 ฟังก์ชันสำหรับเปลี่ยนหมวดหมู่ตอนผู้ใช้กดเลือก
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // 👇 อัปเกรดฟังก์ชันสุ่ม ให้คัดกรองหมวดหมู่ก่อน
  void randomizeFood() {
    if (_foods.isEmpty) return;

    // 1. สร้างบ่อสุ่มชั่วคราว
    List<FoodModel> pool = _foods;

    // 2. ถ้าไม่ได้เลือก All ให้คัดเอาเฉพาะหมวดหมู่ที่เลือก
    if (_selectedCategory != 'All') {
      pool = _foods.where((f) => f.category == _selectedCategory).toList();
    }

    // 3. ถ้ากรองแล้วไม่เหลืออาหารในหมวดหมู่นั้นเลย
    if (pool.isEmpty) {
      _selectedFood = null; // คืนค่าว่างไปให้หน้าจอร้องเตือน
      notifyListeners();
      return;
    }

    // 4. สุ่มจากบ่อที่กรองแล้ว
    pool.shuffle();
    _selectedFood = pool.first;
    notifyListeners();
  }

  void addFood(FoodModel food) {
    _foods.add(food);
    _saveData();
    notifyListeners();
  }

  void deleteFood(String id) {
    _foods.removeWhere((food) => food.id == id);
    _saveData();
    notifyListeners();
  }

  // ==========================================
  // ส่วนเซฟข้อมูลลงเครื่อง (โค้ดเดิม)
  // ==========================================
  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = json.encode(
      _foods.map((food) => food.toMap()).toList(),
    );
    await prefs.setString('my_food_list', encodedData);
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString('my_food_list');

    if (encodedData != null) {
      final List<dynamic> decodedData = json.decode(encodedData);
      _foods = decodedData.map((item) => FoodModel.fromMap(item)).toList();
    } else {
      // 👇 อัดเมนูตั้งต้น 20 เมนู สำหรับผู้ใช้ใหม่
      _foods = [
        FoodModel(
          id: '1',
          name: 'ข้าวกะเพราหมูสับไข่ดาว',
          category: 'ข้าว',
          calories: 600,
          imageUrl:
              'https://images.unsplash.com/photo-1626804475297-4160cbdb0a14?w=800',
          description:
              'หมูสับ, ใบกะเพรา, พริก, กระเทียม, ซอสหอยนางรม, น้ำปลา, ไข่ดาวกรอบๆ',
        ),
        FoodModel(
          id: '2',
          name: 'ผัดไทยกุ้งสด',
          category: 'เส้น',
          calories: 550,
          imageUrl:
              'https://images.unsplash.com/photo-1559314809-0d155014e29e?w=800',
          description:
              'เส้นจันท์, กุ้งสดตัวโต, ถั่วงอก, ใบกุยช่าย, เต้าหู้เหลือง, ถั่วลิสงคั่ว, น้ำมะขามเปียก',
        ),
        FoodModel(
          id: '3',
          name: 'ส้มตำปูปลาร้า',
          category: 'ยำ/ตำ',
          calories: 120,
          imageUrl:
              'https://images.unsplash.com/photo-1604537466158-719b1972fed8?w=800',
          description:
              'มะละกอสับ, ปูเค็ม, น้ำปลาร้านัวๆ, พริกแห้ง, กระเทียม, มะเขือเทศ, มะนาว, น้ำปลา',
        ),
        FoodModel(
          id: '4',
          name: 'ข้าวมันไก่',
          category: 'ข้าว',
          calories: 650,
          imageUrl:
              'https://images.unsplash.com/photo-1634628599426-ed1369cfb9ba?w=800',
          description:
              'ไก่ต้มเนื้อนุ่ม, ข้าวมันหุงกระเทียม, น้ำจิ้มเต้าเจี้ยวรสเด็ด, แตงกวา, น้ำซุปโครงไก่',
        ),
        FoodModel(
          id: '5',
          name: 'ก๋วยเตี๋ยวเรือหมูน้ำตก',
          category: 'เส้น',
          calories: 400,
          imageUrl:
              'https://images.unsplash.com/photo-1614081827404-5b4f6ed4979e?w=800',
          description:
              'เส้นเล็ก, หมูตุ๋น, ตับหมู, ลูกชิ้น, ผักบุ้ง, โหระพา, แคบหมู, น้ำตกเลือดหมูเข้มข้น',
        ),
        FoodModel(
          id: '6',
          name: 'ต้มยำกุ้งน้ำข้น',
          category: 'ต้ม/แกง',
          calories: 350,
          imageUrl:
              'https://images.unsplash.com/photo-1548943487-a2e4b43b4850?w=800',
          description:
              'กุ้งแม่น้ำ, เห็ดฟาง, ข่า, ตะไคร้, ใบมะกรูด, พริกเผา, นมข้นจืด, น้ำมะนาว',
        ),
        FoodModel(
          id: '7',
          name: 'ข้าวหมูทอดกระเทียม',
          category: 'ข้าว',
          calories: 500,
          imageUrl:
              'https://images.unsplash.com/photo-1590848970477-8d998188172c?w=800',
          description:
              'หมูชิ้นหมักนุ่ม, กระเทียมเจียวกรอบ, พริกไทย, ซอสปรุงรส, แตงกวาเคียง',
        ),
        FoodModel(
          id: '8',
          name: 'สุกี้น้ำรวมมิตร',
          category: 'ต้ม/แกง',
          calories: 300,
          imageUrl:
              'https://images.unsplash.com/photo-1555126634-323283e090fa?w=800',
          description:
              'วุ้นเส้น, กุ้ง, ปลาหมึก, หมูนุ่ม, ผักบุ้ง, ผักกาดขาว, ไข่ไก่, น้ำจิ้มสุกี้เต้าหู้ยี้',
        ),
        FoodModel(
          id: '9',
          name: 'ข้าวซอยไก่',
          category: 'เส้น',
          calories: 500,
          imageUrl:
              'https://images.unsplash.com/photo-1620950346049-7c87c06796cc?w=800',
          description:
              'น่องไก่ตุ๋น, เส้นบะหมี่แบน, เส้นกรอบ, น้ำแกงกะทิเครื่องเทศ, หอมแดง, ผักกาดดอง, มะนาว',
        ),
        FoodModel(
          id: '10',
          name: 'หมูกระทะ (ชุดเล็ก)',
          category: 'ทอด/ย่าง',
          calories: 800,
          imageUrl:
              'https://images.unsplash.com/photo-1544025162-811c752ba11a?w=800',
          description:
              'หมูสามชั้น, หมูหมักงา, ตับ, กะหล่ำปลี, วุ้นเส้น, น้ำจิ้มสุกี้รสเด็ด',
        ),
        FoodModel(
          id: '11',
          name: 'ยำวุ้นเส้นหมูสับ',
          category: 'ยำ/ตำ',
          calories: 200,
          imageUrl:
              'https://images.unsplash.com/photo-1627308595186-b4d24602f901?w=800',
          description:
              'วุ้นเส้นเหนียวนุ่ม, หมูสับลวก, พริกขี้หนู, หอมใหญ่, มะเขือเทศ, คื่นช่าย, น้ำยำรสแซ่บ',
        ),
        FoodModel(
          id: '12',
          name: 'ข้าวผัดหมู',
          category: 'ข้าว',
          calories: 550,
          imageUrl:
              'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=800',
          description:
              'ข้าวสวย, หมูชิ้น, ไข่ไก่, หอมใหญ่, มะเขือเทศ, ต้นหอม, ซีอิ๊วขาว, มะนาวเคียง',
        ),
        FoodModel(
          id: '13',
          name: 'ราดหน้าหมูหมัก',
          category: 'เส้น',
          calories: 450,
          imageUrl:
              'https://images.unsplash.com/photo-1626844131082-256783844137?w=800',
          description:
              'เส้นใหญ่ผัดซีอิ๊วหอมกระทะ, หมูหมักนุ่มละมุน, ยอดคะน้ากรอบ, น้ำราดหน้าเต้าเจี้ยว',
        ),
        FoodModel(
          id: '14',
          name: 'แกงเขียวหวานไก่',
          category: 'ต้ม/แกง',
          calories: 400,
          imageUrl:
              'https://images.unsplash.com/photo-1615486171448-4fb324f2b96e?w=800',
          description:
              'เนื้อไก่, มะเขือเปราะ, ใบโหระพา, พริกชี้ฟ้า, น้ำกะทิ, พริกแกงเขียวหวาน',
        ),
        FoodModel(
          id: '15',
          name: 'ไก่ย่างจิ้มแจ่ว',
          category: 'ทอด/ย่าง',
          calories: 350,
          imageUrl:
              'https://images.unsplash.com/photo-1598514982205-f36b96d1e8d4?w=800',
          description:
              'สะโพกไก่หมักสามเกลอ, น้ำจิ้มแจ่ว (พริกป่น, ข้าวคั่ว, น้ำปลา, มะนาว, หอมเป)',
        ),
        FoodModel(
          id: '16',
          name: 'ข้าวไข่เจียวหมูสับ',
          category: 'ข้าว',
          calories: 450,
          imageUrl:
              'https://images.unsplash.com/photo-1611078735311-50e5677df5ba?w=800',
          description:
              'ไข่ไก่ 2 ฟอง, หมูสับ, ซอสปรุงรส, น้ำมันปาล์มสำหรับทอดกรอบ, ซอสพริก',
        ),
        FoodModel(
          id: '17',
          name: 'บะหมี่หมูแดง',
          category: 'เส้น',
          calories: 400,
          imageUrl:
              'https://images.unsplash.com/photo-1552611052-33e04de081de?w=800',
          description:
              'บะหมี่ไข่เส้นเหนียวนุ่ม, หมูแดงย่างน้ำผึ้ง, กวางตุ้งลวก, กระเทียมเจียว',
        ),
        FoodModel(
          id: '18',
          name: 'ลาบหมู',
          category: 'ยำ/ตำ',
          calories: 150,
          imageUrl:
              'https://images.unsplash.com/photo-1627308595229-87368d712285?w=800',
          description:
              'หมูสับรวน, ข้าวคั่ว, พริกป่น, หอมแดง, ต้นหอม, ผักชีฝรั่ง, น้ำมะนาว, ใบสระแหน่',
        ),
        FoodModel(
          id: '19',
          name: 'ข้าวหน้าเป็ด',
          category: 'ข้าว',
          calories: 500,
          imageUrl:
              'https://images.unsplash.com/photo-1564834724105-918b73d1b9e0?w=800',
          description:
              'เป็ดย่างหนังกรอบ, ข้าวสวยร้อนๆ, ขิงดอง, ผักกวางตุ้ง, น้ำราดเป็ดสูตรเข้มข้น',
        ),
        FoodModel(
          id: '20',
          name: 'ชาบู (บุฟเฟต์)',
          category: 'ต้ม/แกง',
          calories: 1000,
          imageUrl:
              'https://images.unsplash.com/photo-1526016650454-68a6f48891bc?w=800',
          description:
              'เนื้อสไลด์, หมูสามชั้นสไลด์, ผักกาดขาว, เห็ดเข็มทอง, น้ำซุปดำ, น้ำจิ้มพอนสึ',
        ),
      ];
    }
    notifyListeners();
  }
}
