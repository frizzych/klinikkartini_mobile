import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:intl/intl.dart';

class Topbar extends StatelessWidget {
  final String title;
  final IconData icon;
  final int? notifCount;
  final String userName;
  final String userRole;
  final VoidCallback onProfile;
  final VoidCallback onLogout;

  const Topbar({
    super.key,
    required this.title,
    required this.icon,
    this.notifCount,
    required this.userName,
    required this.userRole,
    required this.onProfile,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateStr = DateFormat('dd MMM yyyy', 'id').format(now);
    final initial = userName.isNotEmpty ? userName[0].toUpperCase() : '?';

    return Container(
      height: 64,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFFE8F0E8), Color(0xFFC9DCC9)]),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 15, color: AppColors.greenMid),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF111827),
                )),
                Text('Klinik Kartini › $title', style: const TextStyle(
                  fontSize: 11.5, color: Color(0xFF9CA3AF),
                )),
              ],
            ),
          ),
          // Date/time
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(dateStr, style: const TextStyle(
                fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF374151),
              )),
              Text(DateFormat('HH:mm:ss').format(now), style: const TextStyle(
                fontSize: 12, color: Color(0xFF9CA3AF),
              )),
            ],
          ),
          const SizedBox(width: 12),
          // Notif bell (if notifCount != null)
          if (notifCount != null)
            _topbarBtn(Icons.notifications_outlined, badge: notifCount! > 0 ? notifCount.toString() : null),
          const SizedBox(width: 8),
          // User chip
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onProfile,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.fromLTRB(6, 6, 12, 6),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFF3F4F6)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 32, height: 32,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF5a8a5a), Color(0xFF375737)]),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Center(child: Text(initial,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13),
                      )),
                    ),
                    const SizedBox(width: 8),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                      Text(userName.split(' ')[0], style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827),
                      )),
                      Text(userRole, style: const TextStyle(
                        fontSize: 10.5, color: Color(0xFF9CA3AF),
                      )),
                    ]),
                    const SizedBox(width: 4),
                    const Icon(Icons.expand_more, size: 16, color: Color(0xFF9CA3AF)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _topbarBtn(IconData icon, {String? badge}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 38, height: 38,
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFF3F4F6)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon, size: 18, color: const Color(0xFF6B7280)),
              if (badge != null)
                Positioned(
                  top: 2, right: 2,
                  child: Container(
                    width: 18, height: 18,
                    decoration: const BoxDecoration(
                      color: AppColors.danger, shape: BoxShape.circle,
                    ),
                    child: Center(child: Text(badge,
                      style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700),
                    )),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
