import 'package:flutter/material.dart';
import 'app_colors.dart';

class ProfileScreen extends StatelessWidget {
  final bool embedded;
  const ProfileScreen({super.key, this.embedded = false});

  @override
  Widget build(BuildContext context) {
    final content = ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      children: [
        Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: kLightGreenTint,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Center(
                child: Text("🧑‍🌾", style: TextStyle(fontSize: 32)),
              ),
            ),
            const SizedBox(width: 16),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Ramesh Kumar",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: kTextDark,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  "+91 98765 43210",
                  style: TextStyle(fontSize: 13.5, color: kTextMuted),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 28),
        _ProfileTile(icon: Icons.shopping_bag_outlined, label: "My Orders"),
        _ProfileTile(icon: Icons.location_on_outlined, label: "Saved Addresses"),
        _ProfileTile(icon: Icons.agriculture_outlined, label: "My Farm Details"),
        _ProfileTile(icon: Icons.language, label: "Language: English"),
        _ProfileTile(icon: Icons.help_outline, label: "Help & Support"),
        _ProfileTile(icon: Icons.logout, label: "Log Out", isDestructive: true),
      ],
    );

    if (embedded) return content;
    return Scaffold(backgroundColor: kBgLight, body: SafeArea(child: content));
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDestructive;
  const _ProfileTile({
    required this.icon,
    required this.label,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? kPriceRed : kTextDark;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: kLine),
            ),
            child: Row(
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                ),
                if (!isDestructive)
                  const Icon(Icons.chevron_right, color: kTextMuted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
