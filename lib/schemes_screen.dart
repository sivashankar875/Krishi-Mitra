import 'package:flutter/material.dart';
import 'app_colors.dart';

class SchemesScreen extends StatelessWidget {
  const SchemesScreen({super.key});

  static final List<_Scheme> _schemes = [
    _Scheme(
      name: "PM-KISAN",
      description: "₹6,000/year income support, paid in 3 installments.",
      status: SchemeStatus.eligible,
      icon: "💵",
    ),
    _Scheme(
      name: "PMFBY — Crop Insurance",
      description: "Insurance cover against crop loss from natural causes.",
      status: SchemeStatus.applied,
      icon: "🛡️",
    ),
    _Scheme(
      name: "Kisan Credit Card",
      description: "Low-interest credit for seeds, fertilizer, and equipment.",
      status: SchemeStatus.eligible,
      icon: "💳",
    ),
    _Scheme(
      name: "Soil Health Card",
      description: "Free soil testing every 2 years from your block office.",
      status: SchemeStatus.notEligible,
      icon: "🧪",
    ),
    _Scheme(
      name: "Drip Irrigation Subsidy",
      description: "Up to 55% subsidy on micro-irrigation equipment.",
      status: SchemeStatus.eligible,
      icon: "💧",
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
          "Govt. Schemes & Subsidies",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
        itemCount: _schemes.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) => _SchemeCard(scheme: _schemes[index]),
      ),
    );
  }
}

enum SchemeStatus { eligible, applied, notEligible }

class _Scheme {
  final String name;
  final String description;
  final SchemeStatus status;
  final String icon;

  _Scheme({
    required this.name,
    required this.description,
    required this.status,
    required this.icon,
  });
}

class _SchemeCard extends StatelessWidget {
  final _Scheme scheme;
  const _SchemeCard({required this.scheme});

  @override
  Widget build(BuildContext context) {
    final statusInfo = _statusInfo(scheme.status);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kLine, width: 1.4),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: kTintGrain,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(scheme.icon, style: const TextStyle(fontSize: 22)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  scheme.name,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: kTextDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  scheme.description,
                  style: const TextStyle(fontSize: 13, color: kTextMuted),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: statusInfo.bg,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        statusInfo.label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: statusInfo.fg,
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (scheme.status != SchemeStatus.notEligible)
                      TextButton(
                        onPressed: () {
                          // TODO: navigate to scheme details / application flow.
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                        ),
                        child: Text(
                          scheme.status == SchemeStatus.applied
                              ? "View status"
                              : "Apply now",
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: kPrimaryGreenDark,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _StatusInfo _statusInfo(SchemeStatus status) {
    switch (status) {
      case SchemeStatus.eligible:
        return _StatusInfo("Eligible", kPrimaryGreenDark, kLightGreenTint);
      case SchemeStatus.applied:
        return _StatusInfo("Application submitted", kGold, kTintGrain);
      case SchemeStatus.notEligible:
        return _StatusInfo("Not eligible", kTextMuted, kBgLight);
    }
  }
}

class _StatusInfo {
  final String label;
  final Color fg;
  final Color bg;
  _StatusInfo(this.label, this.fg, this.bg);
}
