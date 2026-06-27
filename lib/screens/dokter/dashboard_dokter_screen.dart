import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';
import 'package:klinikkartini_mobile/widgets/stat_card.dart';

class DashboardDokterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Dashboard Dokter',
      currentRoute: '/dokter/dashboard',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.people, title: 'Pasien Hari Ini', value: DummyData.pendaftaran.where((p) => p.dokterId == 'DOK001' && p.status != 'selesai').length.toString(), iconBgColor: const Color(0xFFDBEAFE), iconColor: const Color(0xFF3B82F6)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.pending_actions, title: 'Antrian Menunggu', value: DummyData.pendaftaran.where((p) => p.dokterId == 'DOK001' && p.status == 'menunggu').length.toString(), iconBgColor: const Color(0xFFFEF3C7), iconColor: const Color(0xFFF59E0B)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.check_circle, title: 'Selesai Hari Ini', value: DummyData.pendaftaran.where((p) => p.dokterId == 'DOK001' && p.status == 'selesai').length.toString(), iconBgColor: const Color(0xFFD1FAE5), iconColor: const Color(0xFF10B981)),
              )),
            ],
          ),
          const SizedBox(height: 28),
          Text('Antrian Pasien', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['No. Daftar', 'Pasien', 'Keluhan', 'Status'],
            rows: DummyData.pendaftaran.where((p) => p.dokterId == 'DOK001').take(6).map((p) => [
              p.id,
              DummyData.pasien.where((ps) => ps.id == p.pasienId).firstOrNull?.nama ?? '-',
              p.keluhan.length > 25 ? '${p.keluhan.substring(0, 25)}...' : p.keluhan,
              p.status,
            ]).toList(),
            statusMap: DummyData.statusMap,
          ),
          const SizedBox(height: 28),
          Text('Rekam Medis Terbaru', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['Pasien', 'Diagnosa', 'Tanggal'],
            rows: DummyData.resep.take(4).map((r) => [
              DummyData.pasien.where((ps) => ps.id == r.pasienId).firstOrNull?.nama ?? '-',
              r.diagnosa.length > 30 ? '${r.diagnosa.substring(0, 30)}...' : r.diagnosa,
              r.tanggalResep,
            ]).toList(),
          ),
        ],
      ),
    );
  }
}
