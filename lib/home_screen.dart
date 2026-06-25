import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'weather_screen.dart';
import 'lightning_alert_screen.dart';
import 'crop_guide_screen.dart';
import 'schemes_screen.dart';
import 'crop_calendar_screen.dart';
import 'ai_assistant_screen.dart';
import 'marketplace_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'market_prices_screen.dart';

/// Home — restyled to match the bright-green marketplace reference:
/// search bar, category chips, promo banner, then a feature/services
/// grid (since Krishi Mitra's core value is advisory tools, not just
/// a product catalog — the catalog lives one tap away in Marketplace).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  static final List<Widget> _tabs = [
    const _HomeTab(),
    const MarketplaceScreen(embedded: true),
    const CartScreen(embedded: true),
    const ProfileScreen(embedded: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgLight,
      body: SafeArea(child: _tabs[_navIndex]),
      bottomNavigationBar: _BottomNav(
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      children: [
        Row(
          children: [
            const Text(
              "Krishi Mitra",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: kPrimaryGreenDark,
                letterSpacing: -0.3,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: kLightGreenTint,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                children: const [
                  Icon(Icons.circle, size: 14, color: kGold),
                  SizedBox(width: 5),
                  Text(
                    "50",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: kTextDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: kCard,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: kLine),
              ),
              child: const Icon(Icons.notifications_none,
                  size: 19, color: kTextDark),
            ),
          ],
        ),

        const SizedBox(height: 18),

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
                  "Search crops, schemes, advice...",
                  style: TextStyle(fontSize: 14, color: kTextMuted),
                ),
              ),
              Icon(Icons.tune, color: kTextMuted, size: 18),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: kPrimaryGreen,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        "Are you a farmer?",
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Sell your produce\nright here",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
              const Text("🧑‍🌾", style: TextStyle(fontSize: 44)),
            ],
          ),
        ),

        const SizedBox(height: 24),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              "Categories",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: kTextDark,
              ),
            ),
            Text(
              "View all",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: kPrimaryGreenDark,
              ),
            ),
          ],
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

        const SizedBox(height: 26),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              "Farm Services",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: kTextDark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GridView.count(
  crossAxisCount: 2,
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  mainAxisSpacing: 12,
  crossAxisSpacing: 12,
  childAspectRatio: 1.6,
  children: [
    _ServiceTile(
      emoji: "⛅",
      label: "Weather",
      tint: kTintSky,
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const WeatherScreen()),
      ),
    ),

    _ServiceTile(
      emoji: "⚡",
      label: "Lightning Alert",
      tint: kTintSky,
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const LightningAlertScreen()),
      ),
    ),

    _ServiceTile(
      emoji: "🌾",
      label: "Crop Guide",
      tint: kTintHerb,
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const CropGuideScreen()),
      ),
    ),

    _ServiceTile(
      emoji: "📅",
      label: "Crop Calendar",
      tint: kTintHerb,
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const CropCalendarScreen()),
      ),
    ),

    _ServiceTile(
      emoji: "🏛️",
      label: "Govt. Schemes",
      tint: kTintGrain,
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const SchemesScreen()),
      ),
    ),

    _ServiceTile(
      emoji: "💰",
      label: "Market Prices",
      tint: kTintGrain,
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const MarketPricesScreen()),
      ),
    ),

    _ServiceTile(
      emoji: "🤖",
      label: "AI Assistant",
      tint: kTintClay,
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const AiAssistantScreen()),
      ),
    ),
  ],
),
        const SizedBox(height: 26),

        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Browse Marketplace",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: kTextDark,
              ),
            ),
            Text(
              "View all",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: kPrimaryGreenDark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 0.78,
          children: const [
            _ProductPreviewCard(
                emoji: "🍓", name: "Berries", price: "₹500", rating: "4.5"),
            _ProductPreviewCard(
                emoji: "🌿", name: "Tulsi", price: "₹100", rating: "4.9"),
          ],
        ),
      ],
    );
  }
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

class _ServiceTile extends StatelessWidget {
  final String emoji;
  final String label;
  final Color tint;
  final VoidCallback onTap;
  const _ServiceTile({
    required this.emoji,
    required this.label,
    required this.tint,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: kCard,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: kLine),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: tint,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Text(emoji, style: const TextStyle(fontSize: 19))),
              ),
              const Spacer(),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: kTextDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProductPreviewCard extends StatelessWidget {
  final String emoji;
  final String name;
  final String price;
  final String rating;
  const _ProductPreviewCard({
    required this.emoji,
    required this.name,
    required this.price,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
                child: Center(child: Text(emoji, style: const TextStyle(fontSize: 36))),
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
                name,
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
                  Text(rating,
                      style: const TextStyle(fontSize: 11.5, color: kTextMuted)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            price,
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
              onPressed: () {},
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
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.home_filled, "Home"),
      (Icons.explore_outlined, "Explore"),
      (Icons.shopping_cart_outlined, "Cart"),
      (Icons.person_outline, "Profile"),
    ];

    return Container(
      decoration: BoxDecoration(
        color: kCard,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: List.generate(items.length, (i) {
              final isActive = i == currentIndex;
              final (icon, label) = items[i];
              return Expanded(
                child: InkWell(
                  onTap: () => onTap(i),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        icon,
                        size: 22,
                        color: isActive ? kPrimaryGreenDark : kTextMuted,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight:
                              isActive ? FontWeight.w700 : FontWeight.w500,
                          color: isActive ? kPrimaryGreenDark : kTextMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}