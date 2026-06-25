import 'package:flutter/material.dart';

import '../models/mandi_price.dart';
import '../widgets/best_price_card.dart';
import '../widgets/search_market_bar.dart';

class MarketDashboard extends StatefulWidget {
  const MarketDashboard({super.key});

  @override
  State<MarketDashboard> createState() => _MarketDashboardState();
}

class _MarketDashboardState extends State<MarketDashboard> {
  final TextEditingController _searchController =
      TextEditingController();

  List<MandiPrice> marketPrices = [

    const MandiPrice(
      state: "Andhra Pradesh",
      district: "Guntur",
      market: "Guntur APMC",
      commodity: "Chilli",
      variety: "Teja",
      minPrice: "17800",
      maxPrice: "18500",
      modalPrice: "18250",
      arrivalDate: "26-Jun-2026",
    ),

    const MandiPrice(
      state: "Telangana",
      district: "Warangal",
      market: "Warangal Market",
      commodity: "Chilli",
      variety: "Teja",
      minPrice: "17500",
      maxPrice: "18000",
      modalPrice: "17800",
      arrivalDate: "26-Jun-2026",
    ),
  ];

  @override
  Widget build(BuildContext context) {

    final bestPrice = marketPrices.first;

    return Scaffold(

      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(

        elevation: 0,

        backgroundColor: Colors.green,

        title: const Text(
          "Market Dashboard",
        ),

        centerTitle: true,
      ),

      body: SingleChildScrollView(

        child: Column(

          children: [

            const SizedBox(height: 15),

            SearchMarketBar(
              controller: _searchController,
              onChanged: (value) {},
            ),

            const SizedBox(height: 10),

            BestPriceCard(
              price: bestPrice,
            ),

          ],
        ),
      ),
    );
  }
}