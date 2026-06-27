import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';
import 'package:klinikkartini_mobile/widgets/stat_card.dart';

class LaporanScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Laporan',
      currentRoute: '/admin/laporan',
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
                child: StatCard(icon: Icons.calendar_month, title: 'Total Pendaftaran', value: DummyData.pendaftaran.length.toString(), iconBgColor: const Color(0xFFD1FAE5), iconColor: const Color(0xFF10B981)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.attach_money, title: 'Total Pemasukan', value: 'Rp ${DummyData.pembayaran.fold<int>(0, (s, p) => s + p.totalBayar)}', iconBgColor: const Color(0xFFFEF3C7), iconColor: const Color(0xFFF59E0B)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.people_outline, title: 'Total Dokter', value: DummyData.users.where((u) => u.role == 'dokter').length.toString(), iconBgColor: const Color(0xFFEDE9FE), iconColor: const Color(0xFF8B5CF6)),
              )),
            ],
          ),
          const SizedBox(height: 28),
          Text('Ringkasan Pendaftaran', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(11),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12)],
            ),
            child: Column(
              children: [
                _row('Total Pendaftaran', DummyData.pendaftaran.length.toString()),
                const Divider(height: 24),
                _row('Menunggu', DummyData.pendaftaran.where((p) => p.status == 'menunggu').length.toString()),
                const Divider(height: 24),
                _row('Diproses', DummyData.pendaftaran.where((p) => p.status == 'diproses').length.toString()),
                const Divider(height: 24),
                _row('Selesai', DummyData.pendaftaran.where((p) => p.status == 'selesai').length.toString()),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('Pembayaran Terbaru', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['No. Bayar', 'Total', 'Status'],
            rows: DummyData.pembayaran.take(5).map((p) => [
              p.id,
              'Rp ${p.totalBayar}',
              p.statusPembayaran,
            ]).toList(),
            statusMap: DummyData.statusMap,
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13.5, color: Color(0xFF374151))),
        Text(value, style: const TextStyle(fontSize: 13.5, color: Color(0xFF111827), fontWeight: FontWeight.w700)),
      ],
    );
  }
}
