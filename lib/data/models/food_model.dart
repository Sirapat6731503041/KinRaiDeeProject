class FoodModel {
  final String id;
  final String name;
  final String category;
  final int calories;
  final String? imageBase64;
  // 👇 2 ตัวแปรใหม่ที่เพิ่มเข้ามา!
  final String? imageUrl;
  final String description;

  FoodModel({
    required this.id,
    required this.name,
    required this.category,
    required this.calories,
    this.imageBase64,
    this.imageUrl,
    this.description = 'ไม่มีรายละเอียด', // ถ้าลืมใส่ ให้ขึ้นคำนี้
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'calories': calories,
      'imageBase64': imageBase64,
      'imageUrl': imageUrl, // เพิ่ม
      'description': description, // เพิ่ม
    };
  }

  factory FoodModel.fromMap(Map<String, dynamic> map) {
    return FoodModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      calories: map['calories']?.toInt() ?? 0,
      imageBase64: map['imageBase64'],
      imageUrl: map['imageUrl'], // เพิ่ม
      description: map['description'] ?? 'ไม่มีรายละเอียด', // เพิ่ม
    );
  }
}
