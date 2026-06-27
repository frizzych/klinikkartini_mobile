import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/models/user_model.dart';

class Sidebar extends StatelessWidget {
  final UserModel user;
  final String currentRoute;
  final List<SidebarSection> sections;
  final VoidCallback onLogout;

  const Sidebar({
    super.key,
    required this.user,
    required this.currentRoute,
    required this.sections,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: AppColors.sidebarDark,
      child: Column(
        children: [
          _buildBrand(),
          _buildUserInfo(),
          Expanded(child: _buildNav()),
          _buildLogout(),
        ],
      ),
    );
  }

  Widget _buildBrand() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0x0FFFFFFF))),
      ),
      child: Row(
        children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF5a8a5a), Color(0xFF375737)]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.local_hospital, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Klinik Kartini', style: GoogleFonts.playfairDisplay(
              fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white,
            )),
            Text('Sistem Manajemen Klinik', style: TextStyle(
              fontSize: 9, color: Colors.white.withOpacity(0.4), letterSpacing: 1,
            )),
          ]),
        ],
      ),
    );
  }

  Widget _buildUserInfo() {
    final initial = user.nama.isNotEmpty ? user.nama[0].toUpperCase() : '?';
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF5a8a5a), Color(0xFF375737)]),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(child: Text(initial,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14),
            )),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(user.nama, style: const TextStyle(
                color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600,
              ), overflow: TextOverflow.ellipsis),
              Text(user.role, style: TextStyle(
                color: Colors.white.withOpacity(0.4), fontSize: 10,
              )),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildNav() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      children: sections.expand((section) => [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 14, 8, 6),
          child: Text(section.label, style: TextStyle(
            fontSize: 9.5, fontWeight: FontWeight.w700,
            color: Colors.white.withOpacity(0.25),
            letterSpacing: 1.2,
          )),
        ),
        ...section.items.map((item) => _navItem(item)),
      ]).toList(),
    );
  }

  Widget _navItem(SidebarItem item) {
    final isActive = currentRoute == item.route;
    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: item.onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isActive ? const Color(0x405a8a5a) : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: isActive ? Border.all(color: const Color(0x335a8a5a)) : null,
            ),
            child: Row(
              children: [
                Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(
                    color: isActive ? const Color(0x4D5a8a5a) : Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(item.icon, size: 14,
                    color: isActive ? const Color(0xFF7aa67a) : Colors.white.withOpacity(0.55),
                  ),
                ),
                const SizedBox(width: 10),
                Text(item.label, style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w500,
                  color: isActive ? const Color(0xFFa3c2a3) : Colors.white.withOpacity(0.55),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogout() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0x0FFFFFFF))),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onLogout,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.logout, size: 14, color: Color(0x80FFFFFF)),
                ),
                const SizedBox(width: 10),
                Text('Log Out', style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w500,
                  color: Colors.white.withOpacity(0.5),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SidebarSection {
  final String label;
  final List<SidebarItem> items;
  SidebarSection(this.label, this.items);
}

class SidebarItem {
  final String label;
  final IconData icon;
  final String route;
  final VoidCallback onTap;
  SidebarItem(this.label, this.icon, this.route, this.onTap);
}
