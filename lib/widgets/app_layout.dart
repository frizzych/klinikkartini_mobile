import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/models/app_state.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/sidebar.dart';
import 'package:klinikkartini_mobile/widgets/topbar.dart';

class AppLayout extends StatelessWidget {
  final String title;
  final String currentRoute;
  final Widget child;
  final IconData icon;

  const AppLayout({
    super.key,
    required this.title,
    required this.currentRoute,
    required this.child,
    this.icon = Icons.dashboard_outlined,
  });

  @override
  Widget build(BuildContext context) {
    final user = AppState.currentUser;
    if (user == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, '/login');
      });
      return const SizedBox.shrink();
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Sidebar(
          user: user,
          currentRoute: currentRoute,
          sections: _sections(context, user.role),
          onLogout: () {
            AppState.currentUser = null;
            Navigator.pushReplacementNamed(context, '/login');
          },
        ),
        Expanded(
          child: Column(
            children: [
              Topbar(
                title: title,
                icon: icon,
                userName: user.nama,
                userRole: user.role,
                onProfile: () {},
                onLogout: () {
                  AppState.currentUser = null;
                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),
              Expanded(
                child: Container(
                  color: AppColors.bgContent,
                  padding: const EdgeInsets.all(24),
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<SidebarSection> _sections(BuildContext context, String role) {
    switch (role) {
      case 'admin':
        return [
          SidebarSection('UTAMA', [
            SidebarItem('Dashboard', Icons.dashboard_outlined, '/admin/dashboard', () => _go(context, '/admin/dashboard')),
          ]),
          SidebarSection('DATA MASTER', [
            SidebarItem('Pasien', Icons.people_outline, '/admin/pasien', () => _go(context, '/admin/pasien')),
            SidebarItem('Pendaftaran', Icons.calendar_today_outlined, '/admin/pendaftaran', () => _go(context, '/admin/pendaftaran')),
            SidebarItem('Pembayaran', Icons.account_balance_wallet_outlined, '/admin/pembayaran', () => _go(context, '/admin/pembayaran')),
            SidebarItem('Laporan', Icons.assessment_outlined, '/admin/laporan', () => _go(context, '/admin/laporan')),
          ]),
        ];
      case 'dokter':
        return [
          SidebarSection('UTAMA', [
            SidebarItem('Dashboard', Icons.dashboard_outlined, '/dokter/dashboard', () => _go(context, '/dokter/dashboard')),
          ]),
          SidebarSection('PELAYANAN', [
            SidebarItem('Antrian', Icons.people_outline, '/dokter/antrian', () => _go(context, '/dokter/antrian')),
            SidebarItem('Pemeriksaan', Icons.medical_services_outlined, '/dokter/pemeriksaan', () => _go(context, '/dokter/pemeriksaan')),
            SidebarItem('Rekam Medis', Icons.folder_outlined, '/dokter/rekammedis', () => _go(context, '/dokter/rekammedis')),
          ]),
        ];
      case 'pasien':
        return [
          SidebarSection('UTAMA', [
            SidebarItem('Dashboard', Icons.dashboard_outlined, '/pasien/dashboard', () => _go(context, '/pasien/dashboard')),
          ]),
          SidebarSection('LAYANAN', [
            SidebarItem('Daftar Berobat', Icons.post_add_outlined, '/pasien/daftar', () => _go(context, '/pasien/daftar')),
            SidebarItem('Antrian Saya', Icons.confirmation_number_outlined, '/pasien/antrian', () => _go(context, '/pasien/antrian')),
            SidebarItem('Rekam Medis', Icons.folder_outlined, '/pasien/riwayat', () => _go(context, '/pasien/riwayat')),
            SidebarItem('Pembayaran', Icons.account_balance_wallet_outlined, '/pasien/pembayaran', () => _go(context, '/pasien/pembayaran')),
          ]),
        ];
      case 'apoteker':
        return [
          SidebarSection('UTAMA', [
            SidebarItem('Dashboard', Icons.dashboard_outlined, '/apoteker/dashboard', () => _go(context, '/apoteker/dashboard')),
          ]),
          SidebarSection('OBAT', [
            SidebarItem('Resep Obat', Icons.medication_outlined, '/apoteker/resep', () => _go(context, '/apoteker/resep')),
            SidebarItem('Stok Obat', Icons.inventory_2_outlined, '/apoteker/stokobat', () => _go(context, '/apoteker/stokobat')),
            SidebarItem('Apotek Terdekat', Icons.local_pharmacy_outlined, '/apoteker/apotekterdekat', () => _go(context, '/apoteker/apotekterdekat')),
          ]),
        ];
      default:
        return [];
    }
  }

  void _go(BuildContext context, String route) {
    Navigator.pushReplacementNamed(context, route);
  }
}
