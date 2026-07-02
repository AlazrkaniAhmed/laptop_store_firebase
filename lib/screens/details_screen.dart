import 'package:flutter/material.dart';
import '../models/laptop.dart';

class DetailsScreen extends StatelessWidget {
  final Laptop laptop;
  const DetailsScreen({super.key, required this.laptop});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(laptop.name)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.laptop, size: 100),
            Text(laptop.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(laptop.description),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Exercise 02: العودة بنتيجة ليتم عرضها في SnackBar
                Navigator.pop(context, "تمت الإضافة بنجاح!");
              },
              child: const Text("أضف للسلة والعودة"),
            )
          ],
        ),
      ),
    );
  }
}