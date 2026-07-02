class Laptop {
  final String name;
  final String description;
  final double price;
  final String imageUrl; // أضفنا حقل الصورة ليكون التصميم احترافياً
  int quantity;

  Laptop({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl, // مطلوبة في المنشئ
    this.quantity = 1,
  });

  // لتحويل بيانات JSON القادمة من الإنترنت إلى كائن Laptop
  factory Laptop.fromJson(Map<String, dynamic> json) {
    return Laptop(
      name: json['name'] ?? 'بدون اسم',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      // نضع رابط صورة افتراضي في حال لم يتوفر رابط في الـ JSON
      imageUrl: json['image_url'] ?? 'https://cdn-icons-png.flaticon.com/512/428/428001.png', 
    );
  }

  // ضرورية جداً لحفظ المفضلات في ذاكرة الهاتف (الخطوة 3 في التكليف)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'image_url': imageUrl,
    };
  }
}