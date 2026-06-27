import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconBgColor;
  final Color? iconColor;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.iconBgColor = AppColors.statGreen,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final iColor = iconColor ?? AppColors.greenMid;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iColor, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF111827),
                )),
                const SizedBox(height: 2),
                Text(title, style: const TextStyle(
                  fontSize: 12.5, color: Color(0xFF6B7280),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
