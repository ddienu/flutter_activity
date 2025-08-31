import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final String textToShow;
  final String? imagePath;

  const CustomCard({super.key, required this.textToShow, this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        // 👈 espaciado interno
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (imagePath != null)
              Image.asset(
                imagePath!, // 👈 usa el path dinámico en lugar de "Java.png"
                fit: BoxFit.cover,
                height: 150, // 👈 controla tamaño
              ),
            if (imagePath != null) const SizedBox(height: 10),
            Text(
              textToShow,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
