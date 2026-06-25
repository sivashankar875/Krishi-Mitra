import 'package:flutter/material.dart';
import 'variety_screen.dart';

class MarketPricesScreen extends StatelessWidget {
  const MarketPricesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> crops = [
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
        title: const Text("Market Prices"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: crops.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            child: ListTile(
              title: Text(
                crops[index],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VarietyScreen(
                      cropName: crops[index],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}