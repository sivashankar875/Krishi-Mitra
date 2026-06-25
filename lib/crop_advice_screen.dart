import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Crop Advice — replaces the single-crop Mirchi Advice screen with a
/// crop picker (8 major Indian crops) + the same expandable-topic
/// structure per crop. General-purpose guidance; exact fertilizer doses
/// always depend on local soil testing, which is called out in the UI
/// rather than given as a false-precision number.
class CropAdviceScreen extends StatefulWidget {
  const CropAdviceScreen({super.key});

  @override
  State<CropAdviceScreen> createState() => _CropAdviceScreenState();
}

class _CropAdviceScreenState extends State<CropAdviceScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final crop = cropDatabase[_selectedIndex];

    return Scaffold(
      backgroundColor: kBgLight,
      appBar: AppBar(
        backgroundColor: kBgLight,
        elevation: 0,
        foregroundColor: kTextDark,
        title: const Text(
          "Crop Advice",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
        ),
      ),
      body: Column(
        children: [
          // --- Crop picker row ---
          SizedBox(
            height: 96,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              itemCount: cropDatabase.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final isSelected = index == _selectedIndex;
                final c = cropDatabase[index];
                return GestureDetector(
                  onTap: () => setState(() => _selectedIndex = index),
                  child: Container(
                    width: 72,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? kPrimaryGreenDark : kCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? kPrimaryGreenDark : kLine,
                        width: 1.4,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(c.emoji, style: const TextStyle(fontSize: 24)),
                        const SizedBox(height: 4),
                        Text(
                          c.name,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: isSelected ? Colors.white : kTextDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const Divider(height: 1, color: kLine),

          // --- Selected crop's advice content ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: kLightGreenTint,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, size: 18, color: kPrimaryGreenDark),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "General guidance for ${crop.name.toLowerCase()} cultivation. "
                          "Adjust timing and fertilizer doses based on a local "
                          "soil test for your specific field.",
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: kPrimaryGreenDark,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ...crop.topics.map((topic) => _TopicCard(topic: topic)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Data model
// ---------------------------------------------------------------------------

class CropInfo {
  final String emoji;
  final String name;
  final List<AdviceTopic> topics;
  CropInfo({required this.emoji, required this.name, required this.topics});
}

class AdviceTopic {
  final String emoji;
  final String title;
  final List<String> points;
  AdviceTopic({required this.emoji, required this.title, required this.points});
}

// ---------------------------------------------------------------------------
// Crop database — 8 major Indian crops
// ---------------------------------------------------------------------------

final List<CropInfo> cropDatabase = [
  CropInfo(
    emoji: "🌾",
    name: "Rice",
    topics: [
      AdviceTopic(
        emoji: "🌱",
        title: "Sowing & Transplanting",
        points: [
          "Raise nursery for 20–25 days before transplanting.",
          "Transplant 2–3 seedlings per hill, 20cm x 15cm spacing.",
          "Main Kharif (monsoon) sowing: June–July in most regions.",
        ],
      ),
      AdviceTopic(
        emoji: "💧",
        title: "Watering",
        points: [
          "Maintain 3–5cm standing water during active growth.",
          "Drain field 7–10 days before harvest to ease cutting.",
          "Avoid letting fields dry out completely during tillering and flowering stages.",
        ],
      ),
      AdviceTopic(
        emoji: "🧪",
        title: "Fertilizer",
        points: [
          "Base dose at transplanting: FYM + phosphorus (DAP/SSP) + part of nitrogen.",
          "Split nitrogen (urea) into 3 doses: at transplanting, tillering, and panicle initiation.",
          "Get your soil tested — rice fields often need added zinc and potassium beyond NPK.",
        ],
      ),
      AdviceTopic(
        emoji: "🐛",
        title: "Common Pests",
        points: [
          "Stem borer: dead hearts in young plants — use pheromone traps, avoid excess nitrogen.",
          "Brown planthopper: yellowing, 'hopperburn' patches — avoid dense planting, monitor closely.",
          "Leaf folder: folded leaves with white streaks — neem-based spray if seen early.",
        ],
      ),
      AdviceTopic(
        emoji: "🍂",
        title: "Common Diseases",
        points: [
          "Blast: diamond-shaped lesions on leaves — avoid excess nitrogen, ensure good drainage.",
          "Bacterial leaf blight: water-soaked streaks turning yellow — use resistant varieties.",
          "Sheath blight: lesions near water line — avoid overcrowding, manage water depth.",
        ],
      ),
      AdviceTopic(
        emoji: "🌾",
        title: "Harvesting",
        points: [
          "Harvest when 80–85% of grains turn golden yellow.",
          "Typical duration: 110–150 days depending on variety.",
          "Dry harvested paddy to 14% moisture before storage.",
        ],
      ),
    ],
  ),
  CropInfo(
    emoji: "🌿",
    name: "Wheat",
    topics: [
      AdviceTopic(
        emoji: "🌱",
        title: "Sowing",
        points: [
          "Rabi (winter) crop — sow mid-October to November.",
          "Seed rate: roughly 100kg/hectare for timely sowing.",
          "Line sowing at 20cm row spacing gives better yield than broadcasting.",
        ],
      ),
      AdviceTopic(
        emoji: "💧",
        title: "Watering",
        points: [
          "First irrigation 20–25 days after sowing (crown root stage) is critical.",
          "Total 4–6 irrigations needed depending on soil and rainfall.",
          "Avoid water stress during flowering and grain-filling stages.",
        ],
      ),
      AdviceTopic(
        emoji: "🧪",
        title: "Fertilizer",
        points: [
          "Base dose at sowing: full phosphorus + potassium + 1/3 nitrogen.",
          "Remaining nitrogen split at first and second irrigation.",
          "Soil test before topping up — many wheat belts are also sulfur and zinc deficient.",
        ],
      ),
      AdviceTopic(
        emoji: "🐛",
        title: "Common Pests",
        points: [
          "Aphids: clusters on ear heads — spray neem oil or recommended insecticide if severe.",
          "Termites: damage to roots in dry soil — ensure adequate soil moisture.",
        ],
      ),
      AdviceTopic(
        emoji: "🍂",
        title: "Common Diseases",
        points: [
          "Rust (yellow/brown/black): pustules on leaves — use resistant varieties, monitor in humid spells.",
          "Loose smut: black powdery heads — use treated/certified seed.",
        ],
      ),
      AdviceTopic(
        emoji: "🌾",
        title: "Harvesting",
        points: [
          "Harvest when grains are hard and straw turns golden, typically 110–130 days after sowing.",
          "Avoid delayed harvesting — risk of shattering and bird/rodent loss.",
        ],
      ),
    ],
  ),
  CropInfo(
    emoji: "☁️",
    name: "Cotton",
    topics: [
      AdviceTopic(
        emoji: "🌱",
        title: "Sowing & Spacing",
        points: [
          "Kharif crop — sow with onset of monsoon, typically May–June (varies by region).",
          "Spacing roughly 90cm x 60cm for irrigated hybrid varieties.",
          "Use certified/Bt seed where approved for your region's pest pressure.",
        ],
      ),
      AdviceTopic(
        emoji: "💧",
        title: "Watering",
        points: [
          "Critical irrigation stages: flowering and boll development.",
          "Avoid waterlogging — cotton is highly sensitive to standing water.",
        ],
      ),
      AdviceTopic(
        emoji: "🧪",
        title: "Fertilizer",
        points: [
          "Base dose at sowing: FYM + phosphorus + part nitrogen.",
          "Split nitrogen across squaring and boll development stages.",
          "Soil test to check potassium — cotton is a heavy potassium user.",
        ],
      ),
      AdviceTopic(
        emoji: "🐛",
        title: "Common Pests",
        points: [
          "Pink bollworm: damaged bolls, rosette flowers — pheromone traps, timely sowing/closure.",
          "Whitefly: yellowing, leaf curl virus vector — yellow sticky traps, neem oil.",
          "Aphids & jassids: curling, stunted growth — monitor regularly, neem-based spray.",
        ],
      ),
      AdviceTopic(
        emoji: "🍂",
        title: "Common Diseases",
        points: [
          "Bacterial blight: angular leaf spots — use resistant varieties, treated seed.",
          "Root rot: wilting in patches — avoid waterlogging, crop rotation.",
        ],
      ),
      AdviceTopic(
        emoji: "🌸",
        title: "Harvesting",
        points: [
          "First picking typically 150–160 days after sowing, when bolls fully open.",
          "Pick in multiple rounds (3–5) as bolls mature — don't wait for all to open together.",
          "Pick in dry weather to keep lint quality and price high.",
        ],
      ),
    ],
  ),
  CropInfo(
    emoji: "🎋",
    name: "Sugarcane",
    topics: [
      AdviceTopic(
        emoji: "🌱",
        title: "Planting",
        points: [
          "Plant healthy 2–3 budded setts in furrows, 75–90cm row spacing.",
          "Main planting seasons: spring (Feb–March) or autumn (Sept–Oct) depending on region.",
        ],
      ),
      AdviceTopic(
        emoji: "💧",
        title: "Watering",
        points: [
          "Needs frequent irrigation — sugarcane is a heavy water user (roughly every 7–10 days in dry spells).",
          "Drip irrigation significantly improves water-use efficiency if you can access it.",
        ],
      ),
      AdviceTopic(
        emoji: "🧪",
        title: "Fertilizer",
        points: [
          "Heavy nitrogen requirement — split into 3–4 doses across the growth cycle.",
          "Apply full phosphorus and potassium at planting.",
          "Soil test for micronutrients — sugarcane fields often need added iron and zinc.",
        ],
      ),
      AdviceTopic(
        emoji: "🐛",
        title: "Common Pests",
        points: [
          "Early shoot borer: dead hearts in young cane — remove and destroy affected shoots.",
          "Top borer: bunchy top symptom — pheromone traps, timely detection.",
        ],
      ),
      AdviceTopic(
        emoji: "🍂",
        title: "Common Diseases",
        points: [
          "Red rot: reddish internal tissue, foul smell — use disease-free seed setts, crop rotation.",
          "Smut: black whip-like growth from shoot tip — remove and burn infected clumps.",
        ],
      ),
      AdviceTopic(
        emoji: "🎋",
        title: "Harvesting",
        points: [
          "Maturity typically 10–12 months after planting, depending on variety.",
          "Check sugar content (Brix) before harvest if testing is available locally.",
          "Harvest close to ground level to maximize usable cane length.",
        ],
      ),
    ],
  ),
  CropInfo(
    emoji: "🌽",
    name: "Maize",
    topics: [
      AdviceTopic(
        emoji: "🌱",
        title: "Sowing & Spacing",
        points: [
          "Grown in both Kharif (June–July) and Rabi (Oct–Nov) seasons.",
          "Spacing roughly 60cm x 20cm depending on variety.",
        ],
      ),
      AdviceTopic(
        emoji: "💧",
        title: "Watering",
        points: [
          "Critical stages for irrigation: knee-high stage, flowering, and grain filling.",
          "Avoid water stress especially during silking/flowering — directly affects yield.",
        ],
      ),
      AdviceTopic(
        emoji: "🧪",
        title: "Fertilizer",
        points: [
          "Base dose at sowing: full phosphorus + potassium + 1/3 nitrogen.",
          "Top-dress remaining nitrogen at knee-high stage and before flowering.",
        ],
      ),
      AdviceTopic(
        emoji: "🐛",
        title: "Common Pests",
        points: [
          "Fall armyworm: ragged leaf damage, whorl feeding — monitor early, pheromone traps.",
          "Stem borer: dead hearts, holes in stem — remove and destroy affected plants early.",
        ],
      ),
      AdviceTopic(
        emoji: "🍂",
        title: "Common Diseases",
        points: [
          "Turcicum leaf blight: long grey-green lesions — use resistant varieties, crop rotation.",
          "Stalk rot: lodging plants near maturity — avoid waterlogging, balanced potassium.",
        ],
      ),
      AdviceTopic(
        emoji: "🌽",
        title: "Harvesting",
        points: [
          "Harvest when husks turn dry/brown and kernels are firm, typically 90–120 days.",
          "Dry cobs/grain well before storage to prevent mold.",
        ],
      ),
    ],
  ),
  CropInfo(
    emoji: "🌶️",
    name: "Chilli",
    topics: [
      AdviceTopic(
        emoji: "🌱",
        title: "Sowing & Spacing",
        points: [
          "Sow nursery seedlings 25–30 days before transplanting.",
          "Transplant at 45cm x 30cm spacing for good airflow.",
          "Best sown at the start of monsoon (June–July) or post-monsoon (Oct–Nov) depending on your region.",
        ],
      ),
      AdviceTopic(
        emoji: "💧",
        title: "Watering",
        points: [
          "Irrigate every 7–10 days in normal weather; more often in hot, dry spells.",
          "Avoid waterlogging — chilli roots rot quickly in standing water.",
          "Reduce watering frequency as plants approach fruiting to improve pungency and shelf life.",
        ],
      ),
      AdviceTopic(
        emoji: "🧪",
        title: "Fertilizer",
        points: [
          "Base dose at transplanting: well-rotted FYM + DAP.",
          "First top dose at 30 days: urea, split into 2 applications 15 days apart.",
          "Second dose at flowering: potash-rich fertilizer to support fruit set.",
        ],
      ),
      AdviceTopic(
        emoji: "🐛",
        title: "Common Pests",
        points: [
          "Aphids & thrips: curling leaves, sticky residue — neem oil spray (5ml/litre) every 7 days.",
          "Fruit borer: small holes in fruit — pheromone traps + neem-based spray.",
          "Whitefly: yellowing leaves, sooty mold — yellow sticky traps + neem oil.",
        ],
      ),
      AdviceTopic(
        emoji: "🍂",
        title: "Common Diseases",
        points: [
          "Leaf curl virus: spread by whiteflies — remove and destroy infected plants early.",
          "Damping off (seedlings): improve drainage, avoid overwatering nursery beds.",
          "Anthracnose (fruit rot): dark sunken spots — avoid overhead watering, ensure airflow.",
        ],
      ),
      AdviceTopic(
        emoji: "🌶️",
        title: "Harvesting",
        points: [
          "First harvest typically 75–90 days after transplanting.",
          "Pick when pods are firm and deep red (dry chilli) or glossy green (fresh market).",
          "Harvest every 7–10 days for continuous yield over the season.",
        ],
      ),
    ],
  ),
  CropInfo(
    emoji: "🍅",
    name: "Tomato",
    topics: [
      AdviceTopic(
        emoji: "🌱",
        title: "Sowing & Spacing",
        points: [
          "Raise nursery 25–30 days before transplanting.",
          "Transplant at 60cm x 45cm spacing for indeterminate varieties.",
          "Can be grown in multiple seasons depending on region — avoid extreme heat at flowering.",
        ],
      ),
      AdviceTopic(
        emoji: "💧",
        title: "Watering",
        points: [
          "Keep soil consistently moist but not waterlogged — irregular watering causes fruit cracking.",
          "Reduce watering slightly as fruits begin to ripen.",
        ],
      ),
      AdviceTopic(
        emoji: "🧪",
        title: "Fertilizer",
        points: [
          "Base dose at transplanting: FYM + phosphorus.",
          "Split nitrogen across vegetative growth and flowering stages.",
          "Calcium deficiency causes blossom end rot — consider calcium spray if seen.",
        ],
      ),
      AdviceTopic(
        emoji: "🐛",
        title: "Common Pests",
        points: [
          "Fruit borer: holes in fruit — pheromone traps, neem-based spray.",
          "Whitefly: yellowing, virus vector — yellow sticky traps + neem oil.",
          "Leaf miner: winding white trails on leaves — remove affected leaves early.",
        ],
      ),
      AdviceTopic(
        emoji: "🍂",
        title: "Common Diseases",
        points: [
          "Early blight: dark concentric-ring spots on lower leaves — improve airflow, remove debris.",
          "Late blight: water-soaked patches in cool, humid weather — avoid overhead watering.",
          "Bacterial wilt: sudden wilting without yellowing — crop rotation, avoid waterlogged soil.",
        ],
      ),
      AdviceTopic(
        emoji: "🍅",
        title: "Harvesting",
        points: [
          "First harvest typically 60–80 days after transplanting.",
          "Pick at 'breaker' stage (just starting to color) if transporting far, fully red for local sale.",
          "Harvest every 4–7 days for continuous yield.",
        ],
      ),
    ],
  ),
  CropInfo(
    emoji: "🫘",
    name: "Pulses",
    topics: [
      AdviceTopic(
        emoji: "🌱",
        title: "Sowing",
        points: [
          "Gram (chickpea): Rabi crop, sow October–November.",
          "Moong/Urad: short-duration, can fit as a Zaid (summer) or Kharif crop.",
          "Use rhizobium seed treatment to boost natural nitrogen fixation.",
        ],
      ),
      AdviceTopic(
        emoji: "💧",
        title: "Watering",
        points: [
          "Pulses generally need less water than cereals — avoid overwatering.",
          "Most critical irrigation stage: flowering and pod formation.",
          "Excess water at flowering can cause flower drop and reduced yield.",
        ],
      ),
      AdviceTopic(
        emoji: "🧪",
        title: "Fertilizer",
        points: [
          "Pulses fix their own nitrogen — only a small starter dose is usually needed.",
          "Apply phosphorus at sowing to support root and nodule development.",
          "Avoid excess nitrogen — it can actually reduce nodulation and yield.",
        ],
      ),
      AdviceTopic(
        emoji: "🐛",
        title: "Common Pests",
        points: [
          "Pod borer: holes in developing pods — pheromone traps, neem-based spray.",
          "Aphids: clusters on tender shoots — neem oil if infestation is heavy.",
        ],
      ),
      AdviceTopic(
        emoji: "🍂",
        title: "Common Diseases",
        points: [
          "Wilt: yellowing and drooping — crop rotation, resistant varieties, avoid waterlogging.",
          "Powdery mildew: white powder on leaves — improve airflow, avoid dense sowing.",
        ],
      ),
      AdviceTopic(
        emoji: "🫘",
        title: "Harvesting",
        points: [
          "Harvest when pods dry and rattle, plants turn yellowish-brown.",
          "Typical duration: 90–120 days depending on the pulse and variety.",
          "Dry well before storage to prevent weevil infestation.",
        ],
      ),
    ],
  ),
];

// ---------------------------------------------------------------------------
// Shared expandable topic card widget
// ---------------------------------------------------------------------------

class _TopicCard extends StatefulWidget {
  final AdviceTopic topic;
  const _TopicCard({required this.topic});

  @override
  State<_TopicCard> createState() => _TopicCardState();
}

class _TopicCardState extends State<_TopicCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kLine),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: kTintHerb,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Center(
                      child: Text(widget.topic.emoji,
                          style: const TextStyle(fontSize: 19)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.topic.title,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: kTextDark,
                      ),
                    ),
                  ),
                  Icon(
                    _expanded ? Icons.expand_less : Icons.expand_more,
                    color: kTextMuted,
                  ),
                ],
              ),
            ),
          ),
          if (_expanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.topic.points
                    .map((p) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 2),
                                child: Icon(Icons.circle,
                                    size: 6, color: kPrimaryGreenDark),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  p,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: kTextMuted,
                                    height: 1.45,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ))
                    .toList(),
              ),
            ),
        ],
      ),
    );
  }
}
