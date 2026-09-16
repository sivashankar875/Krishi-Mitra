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

  late List<MandiPrice> _allMarkets;
  late List<MandiPrice> _filteredMarkets;

  @override
  void initState() {
    super.initState();

    _allMarkets = [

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
        state: "Andhra Pradesh",
        district: "Prakasam",
        market: "Ongole APMC",
        commodity: "Chilli",
        variety: "Teja",
        minPrice: "17600",
        maxPrice: "18100",
        modalPrice: "17950",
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

      const MandiPrice(
        state: "Telangana",
        district: "Hyderabad",
        market: "Bowenpally Market",
        commodity: "Chilli",
        variety: "Teja",
        minPrice: "17300",
        maxPrice: "17800",
        modalPrice: "17650",
        arrivalDate: "26-Jun-2026",
      ),

      const MandiPrice(
        state: "Karnataka",
        district: "Mysuru",
        market: "Mysuru APMC",
        commodity: "Chilli",
        variety: "Teja",
        minPrice: "17100",
        maxPrice: "17600",
        modalPrice: "17450",
        arrivalDate: "26-Jun-2026",
      ),
    ];

    _allMarkets.sort(
      (a, b) =>
          int.parse(b.modalPrice).compareTo(
            int.parse(a.modalPrice),
          ),
    );

    _filteredMarkets = List.from(_allMarkets);
  }

  void _search(String value) {
    setState(() {
      if (value.isEmpty) {
        _filteredMarkets = List.from(_allMarkets);
      } else {
        _filteredMarkets = _allMarkets.where((market) {
          return market.market
                  .toLowerCase()
                  .contains(value.toLowerCase()) ||
              market.district
                  .toLowerCase()
                  .contains(value.toLowerCase()) ||
              market.state
                  .toLowerCase()
                  .contains(value.toLowerCase());
        }).toList();
      }
    });
  }

  void _refresh() {
    setState(() {
      _filteredMarkets = List.from(_allMarkets);
      _searchController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Market prices refreshed"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bestPrice = _allMarkets.first;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Market Dashboard",
        ),
        actions: [
          IconButton(
            onPressed: _refresh,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: Column(
        children: [

          SearchMarketBar(
            controller: _searchController,
            onChanged: _search,
          ),

          BestPriceCard(
            price: bestPrice,
          ),

          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Top Markets",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Expanded(
            child:
            ListView.builder(
  itemCount: _filteredMarkets.length,
  itemBuilder: (context, index) {
    final price = _filteredMarkets[index];

    return MarketTile(
      price: price,
      onTap: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              title: Text(price.market),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    "📍 ${price.district}, ${price.state}",
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "🌾 Crop : ${price.commodity}",
                  ),

                  Text(
                    "🌱 Variety : ${price.variety}",
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "💰 Min Price : ₹${price.minPrice}",
                  ),

                  Text(
                    "💰 Max Price : ₹${price.maxPrice}",
                  ),

                  Text(
                    "🏆 Modal Price : ₹${price.modalPrice}",
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "📅 Updated : ${price.arrivalDate}",
                  ),
                ],
              ),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Close"),
                ),
              ],
            );
          },
        );
      },
    );
  },
),

        ),
      ],
    ),
  );
  }
}