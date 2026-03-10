import 'package:flutter/material.dart';
import 'secondscreen.dart';

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  final TextEditingController sneakersController = TextEditingController();
  final TextEditingController handbagController = TextEditingController();
  final TextEditingController watchController = TextEditingController();
  final TextEditingController sunglassesController = TextEditingController();

  String? errorMessage;

  void processData() {
  final s = int.tryParse(sneakersController.text.trim());
  final h = int.tryParse(handbagController.text.trim());
  final w = int.tryParse(watchController.text.trim());
  final g = int.tryParse(sunglassesController.text.trim());

  if (s == null || h == null || w == null || g == null) {
    setState(() {
      errorMessage = "Please enter valid numbers";
    });
    return;
  }

  setState(() {
    errorMessage = null;
  });

  final double subtotal = (s * 899) + (h * 650) + (w * 1200) + (g * 350);
  final shipping = subtotal * 0.05;
  final tax = (subtotal + shipping) * 0.08;
  final total = subtotal + shipping + tax;

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => SecondScreen(
        sneakersQty: s,
        handbagQty: h,
        watchQty: w,
        sunglassesQty: g,
        subtotal: subtotal,
        shipping: shipping,
        tax: tax,
        total: total,
      ),
    ),
  );
}
  

  Widget productRow(String name, int price, TextEditingController controller) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
           
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text("₱$price"),
              ],
            ),
            
            SizedBox(
              width: 50, 
              child: TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  hintText: "0",
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 4,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ShopEase Catalog")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            productRow("Sneakers", 899, sneakersController),
            productRow("Handbag", 650, handbagController),
            productRow("Watch", 1200, watchController),
            productRow("Sunglasses", 350, sunglassesController),
            const SizedBox(height: 10),
            if (errorMessage != null)
              Text(errorMessage!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: processData, child: const Text("Submit")),
          ],
        ),
      ),
    );
  }
}