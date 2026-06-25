import 'package:flutter/material.dart';
import 'state_screen.dart';

class VarietyScreen extends StatelessWidget {
  final String cropName;

  const VarietyScreen({
    super.key,
    required this.cropName,
  });

  @override
  Widget build(BuildContext context) {
    Map<String, List<String>> cropVarieties = {
      "🌾 Rice": [
        "Sona Masuri",
        "Samba Mahsuri",
        "Swarna",
        "MTU 1010",
        "IR64",
        "Ponni",
        "Basmati"
      ],
      "🌾 Wheat": [
        "HD 2967",
        "HD 3086",
        "PBW 343",
        "DBW 187",
        "Sharbati"
      ],
      "🌱 Cotton": [
        "Bt Cotton",
        "Bunny Bt",
        "Mallika Bt",
        "RCH 2 Bt"
      ],
      "🎋 Sugarcane": [
        "Co 0238",
        "Co 86032",
        "Co 99004"
      ],
      "🌽 Maize": [
        "DHM 103",
        "DHM 117",
        "DHM 121",
        "Sweet Corn"
      ],
      "🌶️ Chilli": [
        "Guntur Sannam",
        "Teja",
        "Byadgi",
        "LCA 334",
        "Wonder Hot"
      ],
      "🍅 Tomato": [
        "Arka Rakshak",
        "Arka Vikas",
        "Pusa Ruby",
        "US 440"
      ],
      "🫘 Pulses": [
        "Red Gram",
        "Green Gram",
        "Black Gram",
        "Bengal Gram"
      ],
      "🧅 Onion": [
        "Bhima Red",
        "N-53",
        "Pusa Red"
      ],
      "🥜 Groundnut": [
        "Kadiri-6",
        "JL-24",
        "TAG-24",
        "Dharani"
      ],
    };

    final varieties = cropVarieties[cropName] ?? ["General"];

    return Scaffold(
      appBar: AppBar(
        title: Text(cropName),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: varieties.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(
                varieties[index],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => StateScreen(
                      cropName: cropName,
                      varietyName: varieties[index],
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