import 'package:flutter/material.dart';
import 'app_colors.dart';

class CropCalendarScreen extends StatelessWidget {
  const CropCalendarScreen({super.key});

  static final List<_CalendarStage> _stages = [
    _CalendarStage(
      week: "Week 1",
      title: "Land Preparation",
      detail: "Plough the field and apply base fertilizer (FYM).",
      icon: "🚜",
      isDone: true,
    ),
    _CalendarStage(
      week: "Week 2",
      title: "Sowing",
      detail: "Sow chilli seedlings, 45cm row spacing.",
      icon: "🌱",
      isDone: true,
    ),
    _CalendarStage(
      week: "Week 4",
      title: "First Irrigation",
      detail: "Light irrigation. Check soil moisture daily this week.",
      icon: "💧",
      isDone: false,
      isToday: true,
    ),
    _CalendarStage(
      week: "Week 6",
      title: "First Fertilizer Dose",
      detail: "Apply nitrogen-based fertilizer as per soil test.",
      icon: "🧪",
      isDone: false,
    ),
    _CalendarStage(
      week: "Week 9",
      title: "Pest Watch",
      detail: "Inspect for aphids and thrips. Use Mirchi Advice if seen.",
      icon: "🔍",
      isDone: false,
    ),
    _CalendarStage(
      week: "Week 14",
      title: "Harvest",
      detail: "Begin first picking when pods turn deep red.",
      icon: "🌶️",
      isDone: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgLight,
      appBar: AppBar(
        backgroundColor: kBgLight,
        elevation: 0,
        foregroundColor: kTextDark,
        title: const Text(
          "Crop Calendar",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(18, 4, 18, 16),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: kLightGreenTint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: const [
                Text("🌶️", style: TextStyle(fontSize: 20)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Chilli — sown 28 days ago",
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: kPrimaryGreenDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
              itemCount: _stages.length,
              itemBuilder: (context, index) {
                final stage = _stages[index];
                final isLast = index == _stages.length - 1;
                return _TimelineRow(stage: stage, isLast: isLast);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CalendarStage {
  final String week;
  final String title;
  final String detail;
  final String icon;
  final bool isDone;
  final bool isToday;

  _CalendarStage({
    required this.week,
    required this.title,
    required this.detail,
    required this.icon,
    this.isDone = false,
    this.isToday = false,
  });
}

class _TimelineRow extends StatelessWidget {
  final _CalendarStage stage;
  final bool isLast;

  const _TimelineRow({required this.stage, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final Color dotColor = stage.isDone
        ? kPrimaryGreen
        : stage.isToday
            ? kGold
            : kLine;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 16,
                height: 16,
                margin: const EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: stage.isDone || stage.isToday ? dotColor : kCard,
                  shape: BoxShape.circle,
                  border: Border.all(color: dotColor, width: 2.5),
                ),
                child: stage.isDone
                    ? const Icon(Icons.check, size: 10, color: Colors.white)
                    : null,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    color: kLine,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: stage.isToday ? Colors.white : Colors.white.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: stage.isToday ? kGold : kLine.withValues(alpha: 0.7),
                    width: stage.isToday ? 1.6 : 1.2,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(stage.icon, style: const TextStyle(fontSize: 22)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                stage.week.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                  color: stage.isToday
                                      ? kPrimaryGreenDark
                                      : kTextMuted,
                                ),
                              ),
                              if (stage.isToday) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: kGold,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: const Text(
                                    "TODAY",
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w800,
                                      color: kTextDark,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            stage.title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: kTextDark,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            stage.detail,
                            style: const TextStyle(
                              fontSize: 13,
                              color: kTextMuted,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
