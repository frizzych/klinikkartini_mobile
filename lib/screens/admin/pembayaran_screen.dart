import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';
import 'package:klinikkartini_mobile/widgets/stat_card.dart';

class PembayaranScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Data Pembayaran',
      currentRoute: '/admin/pembayaran',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.account_balance_wallet, title: 'Total Pemasukan', value: 'Rp ${DummyData.pembayaran.fold<int>(0, (s, p) => s + p.totalBayar)}', iconBgColor: const Color(0xFFD1FAE5), iconColor: const Color(0xFF10B981)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.check_circle, title: 'Lunas', value: DummyData.pembayaran.where((p) => p.statusPembayaran == 'lunas').length.toString(), iconBgColor: const Color(0xFFDBEAFE), iconColor: const Color(0xFF3B82F6)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.pending, title: 'Menunggu', value: DummyData.pembayaran.where((p) => p.statusPembayaran == 'menunggu').length.toString(), iconBgColor: const Color(0xFFFEF3C7), iconColor: const Color(0xFFF59E0B)),
              )),
            ],
          ),
          const SizedBox(height: 24),
          Text('Riwayat Pembayaran', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['No. Bayar', 'Pendaftaran', 'Tanggal', 'Total', 'Status'],
            rows: DummyData.pembayaran.map((p) => [
              p.id,
              p.pendaftaranId,
              p.tanggalBayar,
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
