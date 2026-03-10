import 'package:flutter/material.dart';

class SummaryScreen extends StatelessWidget {
  final int sneakersQty;
  final int handbagQty;
  final int watchQty;
  final int sunglassesQty;

  final double subtotal;
  final double shipping;
  final double tax;
  final double total;

  const SummaryScreen({
    super.key,
    required this.sneakersQty,
    required this.handbagQty,
    required this.watchQty,
    required this.sunglassesQty,
    required this.subtotal,
    required this.shipping,
    required this.tax,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    double sneakersTotal = sneakersQty * 800;
    double handbagTotal = handbagQty * 650;
    double watchTotal = watchQty * 1200;
    double sunglassesTotal = sunglassesQty * 350;

    return Scaffold(
      appBar: AppBar(title: const Text("Thanks for Shopping")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text("Sneakers ($sneakersQty x 800) = ₱$sneakersTotal"),
            Text("Handbag ($handbagQty x 650) = ₱$handbagTotal"),
            Text("Watch ($watchQty x 1200) = ₱$watchTotal"),
            Text("Sunglasses ($sunglassesQty x 350) = ₱$sunglassesTotal"),

            const Divider(height: 30),

            Text("Subtotal: ₱${subtotal.toStringAsFixed(2)}"),
            Text("Shipping: ₱${shipping.toStringAsFixed(2)}"),
            Text("Tax: ₱${tax.toStringAsFixed(2)}"),

            const SizedBox(height: 10),

            Text(
              "TOTAL: ₱${total.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Go Back"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
