import 'package:flutter/material.dart';
import 'login_screen.dart'
    show
        kLeaf,
        kLeafDark,
        kTerracotta,
        kLine,
        kSubtleText;

const _kPink = Color(0xFFFBE6EC);
const _kPinkIcon = Color(0xFFE0728E);

const _kOrange = Color(0xFFFCEFD6);
const _kOrangeIcon = Color(0xFFD8A13B);

const _kGreen = Color(0xFFE4F3E6);
const _kGreenIcon = Color(0xFF4A9457);

const _kBlue = Color(0xFFE8F1FB);
const _kBlueIcon = Color(0xFF3E7BC4);

const _kPurple = Color(0xFFF1E8FB);
const _kPurpleIcon = Color(0xFF8358C4);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  final int _coins = 50;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isMobile = width < 600;
    final bool isTablet = width >= 600 && width < 1024;
    final bool isDesktop = width >= 1024;

    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF6),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isDesktop
                        ? 1250
                        : isTablet
                            ? 900
                            : double.infinity,
                  ),
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isMobile
                                ? 16
                                : isTablet
                                    ? 28
                                    : 40,
                          ),
                          child: _TopBar(
                            coins: _coins,
                            isDesktop: isDesktop,
                          ),
                        ),
                      ),

                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            isMobile
                                ? 16
                                : isTablet
                                    ? 28
                                    : 40,
                            8,
                            isMobile
                                ? 16
                                : isTablet
                                    ? 28
                                    : 40,
                            0,
                          ),
                          child: _HeroSection(
                            isMobile: isMobile,
                          ),
                        ),
                      ),

                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            isMobile
                                ? 16
                                : isTablet
                                    ? 28
                                    : 40,
                            16,
                            isMobile
                                ? 16
                                : isTablet
                                    ? 28
                                    : 40,
                            24,
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              const _SearchBar(),

                              const SizedBox(height: 16),

                              const _SellBanner(),

                              const SizedBox(height: 24),

                              _SectionHeader(
                                title: 'Categories',
                                subtitle:
                                    'Fresh farm products',
                                onViewAll: () {},
                              ),

                              const SizedBox(height: 12),

                              _CategoriesGrid(
                                isDesktop: isDesktop,
                              ),

                              const SizedBox(height: 28),

                              _SectionHeader(
                                title: 'Farm Services',
                                subtitle:
                                    'Smart tools for smarter farming',
                                onViewAll: () {},
                              ),

                              const SizedBox(height: 12),

                              _ServicesGrid(
                                isDesktop: isDesktop,
                              ),

                              const SizedBox(height: 22),

                              _FeatureCards(
                                isMobile: isMobile,
                              ),

                              const SizedBox(height: 10),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            _BottomNavBar(
              currentIndex: _navIndex,
              onTap: (index) {
                setState(() {
                  _navIndex = index;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

/* ================================================================
   TOP BAR
================================================================ */

class _TopBar extends StatelessWidget {
  final int coins;
  final bool isDesktop;

  const _TopBar({
    required this.coins,
    required this.isDesktop,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: isDesktop ? 48 : 40,
            height: isDesktop ? 48 : 40,
            decoration: BoxDecoration(
              color: kLeaf.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.eco,
              color: kLeafDark,
              size: isDesktop ? 25 : 21,
            ),
          ),

          const SizedBox(width: 10),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'BhoomIQ',
                style: TextStyle(
                  fontSize: isDesktop ? 24 : 19,
                  fontWeight: FontWeight.w800,
                  color: kLeafDark,
                ),
              ),

              Text(
                'Empowering Indian Farmers 🇮🇳',
                style: TextStyle(
                  fontSize: isDesktop ? 12.5 : 10.5,
                  color: kSubtleText,
                ),
              ),
            ],
          ),

          const Spacer(),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3D6),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Text(
                  '🪙',
                  style: TextStyle(fontSize: 13),
                ),
                const SizedBox(width: 5),
                Text(
                  '$coins',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF8A6A1E),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: kLine,
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    Icons.notifications_none,
                    color: kLeafDark,
                    size: 21,
                  ),
                ),

                Positioned(
                  right: 7,
                  top: 7,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* ================================================================
   HERO
================================================================ */

class _HeroSection extends StatelessWidget {
  final bool isMobile;

  const _HeroSection({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final height = isMobile ? 190.0 : 260.0;

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/hero_field.png',
              fit: BoxFit.cover,
              errorBuilder:
                  (context, error, stackTrace) {
                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF9FCB8A),
                        Color(0xFF3F7D3A),
                      ],
                    ),
                  ),
                );
              },
            ),

            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.black.withValues(alpha: 0.48),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            Positioned(
              left: 20,
              bottom: 20,
              right: isMobile ? 20 : 260,
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good morning, Farmer! 🌱',
                    style: TextStyle(
                      fontSize: isMobile ? 20 : 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    'Better farming for a brighter tomorrow.',
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 15,
                      color: Colors.white
                          .withValues(alpha: 0.92),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              right: 16,
              top: 16,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color:
                      Colors.white.withValues(alpha: 0.94),
                  borderRadius:
                      BorderRadius.circular(16),
                ),
                child: const Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 14,
                          color: kLeafDark,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Hyderabad, TG',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight:
                                FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          '☀️',
                          style:
                              TextStyle(fontSize: 16),
                        ),
                        SizedBox(width: 5),
                        Text(
                          '28°C',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight:
                                FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Partly Cloudy',
                      style: TextStyle(
                        fontSize: 9.5,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================================================================
   SEARCH
================================================================ */

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding:
          const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: kLine,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.search,
            color: kSubtleText,
            size: 21,
          ),

          const SizedBox(width: 10),

          const Expanded(
            child: Text(
              'Search crops, mandi prices, weather, schemes...',
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                color: kSubtleText,
              ),
            ),
          ),

          Icon(
            Icons.tune,
            color: kLeafDark,
            size: 20,
          ),
        ],
      ),
    );
  }
}

/* ================================================================
   SELL BANNER
================================================================ */

class _SellBanner extends StatelessWidget {
  const _SellBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF27A94B),
            Color(0xFF16813A),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Are you a farmer?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 3),

                Text(
                  'Sell your produce\nright here',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    height: 1.1,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  'Get better prices, connect with buyers',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 10.5,
                  ),
                ),

                SizedBox(height: 12),

                _SmallWhiteButton(),
              ],
            ),
          ),

          const SizedBox(width: 12),

          Container(
            width: 95,
            height: 105,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.agriculture,
              color: Colors.white,
              size: 48,
            ),
          ),
        ],
      ),
    );
  }
}

class _SmallWhiteButton extends StatelessWidget {
  const _SmallWhiteButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Start Selling',
            style: TextStyle(
              color: kLeafDark,
              fontWeight: FontWeight.w800,
              fontSize: 11.5,
            ),
          ),
          const SizedBox(width: 5),
          Icon(
            Icons.arrow_forward,
            size: 14,
            color: kLeafDark,
          ),
        ],
      ),
    );
  }
}

/* ================================================================
   SECTION HEADER
================================================================ */

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback onViewAll;

  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),

              if (subtitle != null)
                Text(
                  subtitle!,
                  style: TextStyle(
                    fontSize: 10.5,
                    color: kSubtleText,
                  ),
                ),
            ],
          ),
        ),

        TextButton(
          onPressed: onViewAll,
          child: Text(
            'View all →',
            style: TextStyle(
              color: kLeafDark,
              fontWeight: FontWeight.w700,
              fontSize: 11.5,
            ),
          ),
        ),
      ],
    );
  }
}

/* ================================================================
   CATEGORIES
================================================================ */

class _CategoriesGrid extends StatelessWidget {
  final bool isDesktop;

  const _CategoriesGrid({
    required this.isDesktop,
  });

  static const items = [
    (
      '🍎',
      'Fruits',
      'Fresh & Nutritious',
      _kPink
    ),
    (
      '🌾',
      'Grains',
      'Daily Essentials',
      _kOrange
    ),
    (
      '🌿',
      'Herbs',
      'Natural & Healthy',
      _kGreen
    ),
    (
      '🥕',
      'Vegetables',
      'Farm Fresh',
      _kBlue
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics:
          const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio:
            isDesktop ? 1.8 : 1.05,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return Container(
          padding:
              const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 6,
          ),
          decoration: BoxDecoration(
            color: item.$4,
            borderRadius:
                BorderRadius.circular(17),
          ),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                item.$1,
                style:
                    const TextStyle(fontSize: 25),
              ),

              const SizedBox(height: 5),

              Text(
                item.$2,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                item.$3,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 8,
                  color: kSubtleText,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/* ================================================================
   SERVICES
================================================================ */

class _ServicesGrid extends StatelessWidget {
  final bool isDesktop;

  const _ServicesGrid({
    required this.isDesktop,
  });

  static const services = [
    (
      Icons.wb_sunny_outlined,
      'Weather',
      'Live forecast & updates',
      _kBlue,
      _kBlueIcon,
    ),
    (
      Icons.bolt,
      'Lightning Alert',
      'Get early warnings',
      _kOrange,
      _kOrangeIcon,
    ),
    (
      Icons.eco_outlined,
      'Crop Guide',
      'Best practices & tips',
      _kGreen,
      _kGreenIcon,
    ),
    (
      Icons.calendar_month_outlined,
      'Crop Calendar',
      'Sowing & harvest',
      _kPink,
      _kPinkIcon,
    ),
    (
      Icons.account_balance_outlined,
      'Govt. Schemes',
      'Benefits for farmers',
      _kBlue,
      _kBlueIcon,
    ),
    (
      Icons.currency_rupee,
      'Market Prices',
      'Live mandi prices',
      _kGreen,
      _kGreenIcon,
    ),
    (
      Icons.smart_toy_outlined,
      'AI Farm Advisor',
      'Ask farming questions',
      _kPurple,
      _kPurpleIcon,
    ),
    (
      Icons.camera_alt_outlined,
      'Disease Detection',
      'Check crop health',
      _kOrange,
      _kOrangeIcon,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics:
          const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isDesktop ? 4 : 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio:
            isDesktop ? 2.1 : 1.42,
      ),
      itemBuilder: (context, index) {
        final service = services[index];

        return Material(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(17),
          child: InkWell(
            borderRadius:
                BorderRadius.circular(17),
            onTap: () {},
            child: Container(
              padding:
                  const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(17),
                border: Border.all(
                  color: kLine,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: service.$4,
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    child: Icon(
                      service.$1,
                      size: 20,
                      color: service.$5,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Text(
                          service.$2,
                          maxLines: 1,
                          overflow:
                              TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight:
                                FontWeight.w800,
                          ),
                        ),

                        const SizedBox(height: 3),

                        Text(
                          service.$3,
                          maxLines: 2,
                          overflow:
                              TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 8.5,
                            color: kSubtleText,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Icon(
                    Icons.arrow_forward_ios,
                    size: 11,
                    color: kLeaf,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/* ================================================================
   AI + DISEASE CARDS
================================================================ */

class _FeatureCards extends StatelessWidget {
  final bool isMobile;

  const _FeatureCards({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    if (isMobile) {
      return const Column(
        children: [
          _AiCard(),
          SizedBox(height: 12),
          _DiseaseCard(),
        ],
      );
    }

    return const Row(
      children: [
        Expanded(
          child: _AiCard(),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _DiseaseCard(),
        ),
      ],
    );
  }
}

class _AiCard extends StatelessWidget {
  const _AiCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFE1F4DF),
            Color(0xFFCDECCB),
          ],
        ),
        borderRadius:
            BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          const Text(
            '🤖',
            style: TextStyle(fontSize: 40),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Ask BhoomIQ',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: kLeafDark,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  'Get answers about crops, soil, fertilizer and weather.',
                  style: TextStyle(
                    fontSize: 10.5,
                    height: 1.3,
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: kLeafDark,
                    borderRadius:
                        BorderRadius.circular(11),
                  ),
                  child: const Text(
                    'Start Chatting  →',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight:
                          FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DiseaseCard extends StatelessWidget {
  const _DiseaseCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFFF1D8),
            Color(0xFFFFE6BA),
          ],
        ),
        borderRadius:
            BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          const Text(
            '📷',
            style: TextStyle(fontSize: 40),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Check Your Crop',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: kLeafDark,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  'Upload a crop photo to detect possible diseases.',
                  style: TextStyle(
                    fontSize: 10.5,
                    height: 1.3,
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: kTerracotta,
                    borderRadius:
                        BorderRadius.circular(11),
                  ),
                  child: const Text(
                    'Upload Photo  →',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight:
                          FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* ================================================================
   BOTTOM NAVIGATION
================================================================ */

class _BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _BottomNavBar({
    required this.currentIndex,
    required this.onTap,
  });

  static const items = [
    (
      Icons.home_outlined,
      Icons.home,
      'Home',
    ),
    (
      Icons.explore_outlined,
      Icons.explore,
      'Explore',
    ),
    (
      Icons.shopping_cart_outlined,
      Icons.shopping_cart,
      'Cart',
    ),
    (
      Icons.person_outline,
      Icons.person,
      'Profile',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: kLine,
          ),
        ),
      ),
      padding:
          const EdgeInsets.symmetric(
        vertical: 9,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(
            maxWidth: 700,
          ),
          child: Row(
            children: List.generate(
              items.length,
              (index) {
                final item = items[index];
                final selected =
                    currentIndex == index;

                return Expanded(
                  child: InkWell(
                    onTap: () =>
                        onTap(index),
                    child: Column(
                      mainAxisSize:
                          MainAxisSize.min,
                      children: [
                        Icon(
                          selected
                              ? item.$2
                              : item.$1,
                          color: selected
                              ? kLeafDark
                              : kSubtleText,
                          size: 22,
                        ),

                        const SizedBox(height: 3),

                        Text(
                          item.$3,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: selected
                                ? FontWeight.w800
                                : FontWeight.w500,
                            color: selected
                                ? kLeafDark
                                : kSubtleText,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}