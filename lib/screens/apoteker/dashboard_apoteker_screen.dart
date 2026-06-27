import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';
import 'package:klinikkartini_mobile/widgets/stat_card.dart';

class DashboardApotekerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Dashboard Apoteker',
      currentRoute: '/apoteker/dashboard',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.medication, title: 'Resep Baru', value: DummyData.resep.length.toString(), iconBgColor: const Color(0xFFDBEAFE), iconColor: const Color(0xFF3B82F6)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.inventory_2, title: 'Stok Obat', value: DummyData.stokObat.where((s) => s.stok > 0).length.toString(), iconBgColor: const Color(0xFFD1FAE5), iconColor: const Color(0xFF10B981)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.warning_amber, title: 'Stok Menipis', value: DummyData.stokObat.where((s) => s.stok < 20).length.toString(), iconBgColor: const Color(0xFFFEF3C7), iconColor: const Color(0xFFF59E0B)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.checklist, title: 'Resep Diproses', value: DummyData.resep.length.toString(), iconBgColor: const Color(0xFFEDE9FE), iconColor: const Color(0xFF8B5CF6)),
              )),
            ],
          ),
          const SizedBox(height: 28),
          Text('Resep Terbaru', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['Pasien', 'Diagnosa', 'Obat', 'Tanggal'],
            rows: DummyData.resep.take(5).map((r) => [
              DummyData.pasien.where((ps) => ps.id == r.pasienId).firstOrNull?.nama ?? '-',
              r.diagnosa.length > 25 ? '${r.diagnosa.substring(0, 25)}...' : r.diagnosa,
              r.obat.length > 25 ? '${r.obat.substring(0, 25)}...' : r.obat,
              r.tanggalResep,
            ]).toList(),
          ),
          const SizedBox(height: 28),
          Text('Stok Obat Menipis', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['Nama Obat', 'Stok', 'Satuan'],
            rows: DummyData.stokObat.where((s) => s.stok < 20).map((s) => [
              s.namaObat,
              s.stok.toString(),
              s.satuan,
            ]).toList(),
          ),
        ],
      ),
    );
  }
}
