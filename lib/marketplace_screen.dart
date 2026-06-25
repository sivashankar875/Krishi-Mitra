import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'product_detail_screen.dart';

/// Marketplace — matches reference "Explore" screen: categories row,
/// promo banner, product grid with Add to Cart on each card.
/// [embedded] = true when shown inside HomeScreen's bottom-nav tabs
/// (skips its own AppBar since the parent provides chrome).
class MarketplaceScreen extends StatelessWidget {
  final bool embedded;
  const MarketplaceScreen({super.key, this.embedded = false});

  static final List<_Product> _products = [
    _Product(emoji: "🍓", name: "Berries", price: 500, rating: 4.5, reviews: 672),
    _Product(emoji: "🌿", name: "Tulsi", price: 100, rating: 4.9, reviews: 324),
    _Product(emoji: "🌾", name: "Wheat", price: 800, rating: 4.9, reviews: 526),
    _Product(emoji: "🍅", name: "Tomatoes", price: 50, rating: 4.7, reviews: 874),
    _Product(emoji: "🥛", name: "Milk", price: 70, rating: 4.9, reviews: 580),
    _Product(emoji: "🍎", name: "Apples", price: 120, rating: 4.2, reviews: 458),
  ];

  @override
  Widget build(BuildContext context) {
    final content = ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      children: [
        if (!embedded)
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              "Explore",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: kPrimaryGreenDark,
              ),
            ),
          ),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: kLine),
          ),
          child: const Row(
            children: [
              Icon(Icons.search, color: kTextMuted, size: 20),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Search produce...",
                  style: TextStyle(fontSize: 14, color: kTextMuted),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(16),
          height: 110,
          decoration: BoxDecoration(
            color: kPrimaryGreenDark,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: kGold,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        "50% OFF",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: kTextDark,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Fresh herbs this week",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const Text("🧑‍🌾", style: TextStyle(fontSize: 50)),
            ],
          ),
        ),

        const SizedBox(height: 22),

        const Text(
          "Categories",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: kTextDark,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _CategoryChip(emoji: "🍓", label: "Fruits", tint: kTintFruit),
            const SizedBox(width: 14),
            _CategoryChip(emoji: "🌾", label: "Grains", tint: kTintGrain),
            const SizedBox(width: 14),
            _CategoryChip(emoji: "🌿", label: "Herbs", tint: kTintHerb),
          ],
        ),

        const SizedBox(height: 22),

        const Text(
          "All Produce",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: kTextDark,
          ),
        ),
        const SizedBox(height: 12),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.74,
          ),
          itemBuilder: (context, index) =>
              _ProductCard(product: _products[index]),
        ),
      ],
    );

    if (embedded) return content;

    return Scaffold(backgroundColor: kBgLight, body: SafeArea(child: content));
  }
}

class _Product {
  final String emoji;
  final String name;
  final int price;
  final double rating;
  final int reviews;
  _Product({
    required this.emoji,
    required this.name,
    required this.price,
    required this.rating,
    required this.reviews,
  });
}

class _CategoryChip extends StatelessWidget {
  final String emoji;
  final String label;
  final Color tint;
  const _CategoryChip(
      {required this.emoji, required this.label, required this.tint});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
            child: Center(child: Text(emoji, style: const TextStyle(fontSize: 26))),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: kTextDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final _Product product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ProductDetailScreen(
            emoji: product.emoji,
            name: product.name,
            price: product.price,
          ),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: kCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: kLine),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 86,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: kBgLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child:
                        Text(product.emoji, style: const TextStyle(fontSize: 36)),
                  ),
                ),
                const Positioned(
                  top: 6,
                  right: 6,
                  child: Icon(Icons.favorite_border, size: 18, color: kTextMuted),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: kTextDark,
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, size: 13, color: kGold),
                    const SizedBox(width: 2),
                    Text(
                      "${product.rating} (${product.reviews})",
                      style: const TextStyle(fontSize: 10.5, color: kTextMuted),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              "₹${product.price}",
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: kPrimaryGreenDark,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${product.name} added to cart"),
                      duration: const Duration(milliseconds: 900),
                      backgroundColor: kPrimaryGreenDark,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "Add to Cart",
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
