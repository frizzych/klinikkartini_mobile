import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';
import 'package:klinikkartini_mobile/widgets/stat_card.dart';

class DashboardAdminScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Dashboard Admin',
      currentRoute: '/admin/dashboard',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.people, title: 'Total Pasien', value: DummyData.pasien.length.toString(), iconBgColor: const Color(0xFFDBEAFE), iconColor: const Color(0xFF3B82F6)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.calendar_today, title: 'Pendaftaran Hari Ini', value: DummyData.pendaftaran.where((p) => p.status != 'selesai').length.toString(), iconBgColor: const Color(0xFFD1FAE5), iconColor: const Color(0xFF10B981)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.medical_services, title: 'Jumlah Dokter', value: DummyData.users.where((u) => u.role == 'dokter').length.toString(), iconBgColor: const Color(0xFFEDE9FE), iconColor: const Color(0xFF8B5CF6)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.attach_money, title: 'Pembayaran Hari Ini', value: 'Rp ${DummyData.pembayaran.length * 150}K', iconBgColor: const Color(0xFFFEF3C7), iconColor: const Color(0xFFF59E0B)),
              )),
            ],
          ),
          const SizedBox(height: 28),
          Text('Pendaftaran Terbaru', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['No. Daftar', 'Pasien', 'Dokter', 'Status'],
            rows: DummyData.pendaftaran.take(5).map((p) => [
              p.id,
              DummyData.pasien.where((ps) => ps.id == p.pasienId).firstOrNull?.nama ?? '-',
              DummyData.users.where((u) => u.id == p.dokterId).firstOrNull?.nama ?? '-',
              p.status,
            ]).toList(),
            statusMap: DummyData.statusMap,
          ),
          const SizedBox(height: 28),
          Text('Pembayaran Terbaru', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['No. Bayar', 'Pendaftaran', 'Total', 'Status'],
            rows: DummyData.pembayaran.take(5).map((p) => [
              p.id,
              p.pendaftaranId,
              'Rp ${p.totalBayar}',
              p.statusPembayaran,
            ]).toList(),
            statusMap: DummyData.statusMap,
          ),
        ],
      ),
    );
  }
}
