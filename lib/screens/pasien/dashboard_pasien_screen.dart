import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';
import 'package:klinikkartini_mobile/widgets/stat_card.dart';

class DashboardPasienScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final pasien = DummyData.pasien.firstWhere((p) => p.id == 'PS001');
    return AppLayout(
      title: 'Dashboard Pasien',
      currentRoute: '/pasien/dashboard',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF1F311F), Color(0xFF0B1A0C)]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: const Color(0xFF5a8a5a),
                  child: Text(pasien.nama[0], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(pasien.nama, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                    const SizedBox(height: 3),
                    Text('Pasien ID: ${pasien.id} | ${pasien.jenisKelamin}', style: const TextStyle(fontSize: 12, color: Color(0xFFB8E8BB))),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.event_available, title: 'Pendaftaran Aktif', value: DummyData.pendaftaran.where((p) => p.pasienId == 'PS001' && p.status != 'selesai').length.toString(), iconBgColor: const Color(0xFFDBEAFE), iconColor: const Color(0xFF3B82F6)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.history, title: 'Riwayat Kunjungan', value: DummyData.pendaftaran.where((p) => p.pasienId == 'PS001').length.toString(), iconBgColor: const Color(0xFFD1FAE5), iconColor: const Color(0xFF10B981)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.receipt_long, title: 'Resep Aktif', value: DummyData.resep.where((r) => r.pasienId == 'PS001').length.toString(), iconBgColor: const Color(0xFFEDE9FE), iconColor: const Color(0xFF8B5CF6)),
              )),
            ],
          ),
          const SizedBox(height: 24),
          Text('Riwayat Pendaftaran', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['No. Daftar', 'Dokter', 'Tanggal', 'Status'],
            rows: DummyData.pendaftaran.where((p) => p.pasienId == 'PS001').take(5).map((p) => [
              p.id,
              DummyData.users.where((u) => u.id == p.dokterId).firstOrNull?.nama ?? '-',
              p.tanggalDaftar,
              p.status,
            ]).toList(),
            statusMap: DummyData.statusMap,
          ),
        ],
      ),
    );
  }
}
