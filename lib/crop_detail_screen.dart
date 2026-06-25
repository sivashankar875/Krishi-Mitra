import 'package:flutter/material.dart';

class CropDetailScreen extends StatelessWidget {
  final String cropName;

  const CropDetailScreen({
    super.key,
    required this.cropName,
  });

  @override
  Widget build(BuildContext context) {
    final cropData = {
      "🌾 Rice": {
        "sowing": "June - July",
        "irrigation": "Maintain water level",
        "fertilizer": "Urea, DAP, Potash",
        "disease": "Blast, Brown Spot",
        "harvest": "120-150 days",
      },
      "🌾 Wheat": {
        "sowing": "Nov - Dec",
        "irrigation": "Every 10-15 days",
        "fertilizer": "Urea + DAP",
        "disease": "Rust, Smut",
        "harvest": "120-140 days",
      },
      "🌱 Cotton": {
        "sowing": "April - May",
        "irrigation": "Every 7-10 days",
        "fertilizer": "NPK + Micronutrients",
        "disease": "Bollworm",
        "harvest": "150-180 days",
      },
      "🎋 Sugarcane": {
        "sowing": "Jan - March",
        "irrigation": "Every 7 days",
        "fertilizer": "Nitrogen-rich fertilizer",
        "disease": "Red Rot",
        "harvest": "10-12 months",
      },
      "🌽 Maize": {
        "sowing": "June - July",
        "irrigation": "Every 7 days",
        "fertilizer": "NPK fertilizer",
        "disease": "Leaf Blight",
        "harvest": "100-120 days",
      },
      "🌶️ Chilli": {
        "sowing": "June - August",
        "irrigation": "Every 5 days",
        "fertilizer": "NPK 120:60:60",
        "disease": "Leaf Curl, Anthracnose",
        "harvest": "90-120 days",
      },
      "🍅 Tomato": {
        "sowing": "June - July",
        "irrigation": "Every 3-4 days",
        "fertilizer": "Compost + NPK",
        "disease": "Early Blight",
        "harvest": "80-100 days",
      },
      "🫘 Pulses": {
        "sowing": "June - July",
        "irrigation": "Every 10 days",
        "fertilizer": "DAP",
        "disease": "Wilt",
        "harvest": "90-110 days",
      },
      "🧅 Onion": {
        "sowing": "Oct - Nov",
        "irrigation": "Every 5 days",
        "fertilizer": "NPK + Sulphur",
        "disease": "Purple Blotch",
        "harvest": "120-150 days",
      },
      "🥜 Groundnut": {
        "sowing": "June - July",
        "irrigation": "Every 7 days",
        "fertilizer": "Gypsum + NPK",
        "disease": "Leaf Spot",
        "harvest": "110-130 days",
      },
    };

    final data = cropData[cropName];

    return Scaffold(
      appBar: AppBar(
        title: Text(cropName),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              cropName,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Text("🌱 Sowing Time"),
            Text(data?["sowing"] ?? "Not Available"),

            const SizedBox(height: 15),

            const Text("💧 Irrigation"),
            Text(data?["irrigation"] ?? "Not Available"),

            const SizedBox(height: 15),

            const Text("🧪 Fertilizer"),
            Text(data?["fertilizer"] ?? "Not Available"),

            const SizedBox(height: 15),

            const Text("🦠 Diseases"),
            Text(data?["disease"] ?? "Not Available"),

            const SizedBox(height: 15),

            const Text("🌾 Harvest"),
            Text(data?["harvest"] ?? "Not Available"),
          ],
        ),
      ),
    );
  }
}