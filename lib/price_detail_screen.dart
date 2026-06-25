import 'package:flutter/material.dart';
import 'market_service.dart';

class PriceDetailScreen extends StatelessWidget {
  final String cropName;
  final String varietyName;
  final MandiPrice price;

  const PriceDetailScreen({
    super.key,
    required this.cropName,
    required this.varietyName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(varietyName),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$cropName — $varietyName",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "${price.district}, ${price.state}",
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.red),
                        const SizedBox(width: 8),
                        Text(
                          "Market: ${price.market}",
                          style: const TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        const Icon(Icons.currency_rupee, color: Colors.green),
                        const SizedBox(width: 8),
                        Text(
                          "Min Price: ₹${price.minPrice}",
                          style: const TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        const Icon(Icons.currency_rupee, color: Colors.orange),
                        const SizedBox(width: 8),
                        Text(
                          "Max Price: ₹${price.maxPrice}",
                          style: const TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        const Icon(Icons.trending_up, color: Colors.blue),
                        const SizedBox(width: 8),
                        Text(
                          "Modal Price: ₹${price.modalPrice}",
                          style: const TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, color: Colors.grey),
                        const SizedBox(width: 8),
                        Text(
                          "Reported: ${price.arrivalDate.isEmpty ? 'N/A' : price.arrivalDate}",
                          style: const TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                "Prices are wholesale mandi rates reported by the market, "
                "sourced from the Government of India's AGMARKNET data. "
                "Actual farm-gate prices may vary.",
                style: TextStyle(fontSize: 12, color: Colors.grey, height: 1.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}