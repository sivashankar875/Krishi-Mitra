import 'package:flutter/material.dart';
import 'crop_detail_screen.dart';

class CropGuideScreen extends StatelessWidget {
  const CropGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final crops = [
      "🌾 Rice",
      "🌾 Wheat",
      "🌱 Cotton",
      "🎋 Sugarcane",
      "🌽 Maize",
      "🌶️ Chilli",
      "🍅 Tomato",
      "🫘 Pulses",
      "🧅 Onion", 
      "🥜 Groundnut",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Crop Guide"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: crops.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CropDetailScreen(
                    cropName: crops[index],
                  ),
                ),
              );
            },
            child: Card(
              child: Center(
                child: Text(
                  crops[index],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}