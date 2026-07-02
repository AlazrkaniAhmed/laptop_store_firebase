import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'models/laptop.dart';

class ApiService {
  // هذا رابط تجريبي، يمكنك استخدام أي رابط API حقيقي آخر
  static const String url = 'https://raw.githubusercontent.com/AlazrkaniAhmed/task_data/main/laptops.json';

  static Future<List<Laptop>> getLaptops() async {
    try {
      // 1. محاولة جلب البيانات من الإنترنت (Exercise 1)
      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        
        // 2. حفظ البيانات محلياً للعمل بدون إنترنت لاحقاً (Exercise 3 - Caching)
        await saveToCache(response.body);

        return data.map((item) => Laptop.fromJson(item)).toList();
      } else {
        throw Exception("فشل الاتصال بالسيرفر");
      }
    } catch (e) {
      // 3. في حال فشل الإنترنت: اقرأ من الكاش المحفوظ (Exercise 3 - Offline Support)
      print("أنت تعمل في وضع الأوفلاين بسبب: $e");
      return await readFromCache();
    }
  }

  // دالة لحفظ البيانات في ذاكرة الهاتف
  static Future<void> saveToCache(String jsonString) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/laptops_cache.json');
      await file.writeAsString(jsonString);
    } catch (e) {
      print("خطأ في حفظ الكاش: $e");
    }
  }

  // دالة لقراءة البيانات من ذاكرة الهاتف
  static Future<List<Laptop>> readFromCache() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/laptops_cache.json');

      if (await file.exists()) {
        String content = await file.readAsString();
        final List<dynamic> data = json.decode(content);
        return data.map((item) => Laptop.fromJson(item)).toList();
      }
    } catch (e) {
      print("خطأ في قراءة الكاش: $e");
    }

    // بيانات افتراضية نهائية في حال عدم وجود كاش أو إنترنت
    return [
      Laptop(name: "MacBook Air", description: "M2 Chip", price: 4500.0, imageUrl: ""),
      Laptop(name: "Asus ROG", description: "Gaming Laptop", price: 5500.0, imageUrl: ""),
      Laptop(name: "Lenovo ThinkPad", description: "Business Edition", price: 3800.0, imageUrl: ""),
    ];
  }
// دالة لحفظ قائمة المفضلة في ملف JSON
  static Future<void> saveFavorites(List<Laptop> favorites) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/favorites.json');
    String jsonString = json.encode(favorites.map((l) => l.toJson()).toList());
    await file.writeAsString(jsonString);
  }

  // دالة لقراءة المفضلة عند تشغيل التطبيق
  static Future<List<Laptop>> loadFavorites() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/favorites.json');
      if (await file.exists()) {
        String content = await file.readAsString();
        List list = json.decode(content);
        return list.map((item) => Laptop.fromJson(item)).toList();
      }
    } catch (e) { print("خطأ في تحميل المفضلة: $e"); }
    return [];
  }
}