import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';
import 'package:klinikkartini_mobile/widgets/stat_card.dart';

class AntrianScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Antrian Pasien',
      currentRoute: '/dokter/antrian',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.people, title: 'Antrian', value: DummyData.pendaftaran.where((p) => p.dokterId == 'DOK001' && p.status == 'menunggu').length.toString(), iconBgColor: const Color(0xFFFEF3C7), iconColor: const Color(0xFFF59E0B)),
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: StatCard(icon: Icons.person_pin, title: 'Diproses', value: DummyData.pendaftaran.where((p) => p.dokterId == 'DOK001' && p.status == 'diproses').length.toString(), iconBgColor: const Color(0xFFDBEAFE), iconColor: const Color(0xFF3B82F6)),
              )),
            ],
          ),
          const SizedBox(height: 24),
          Text('Daftar Antrian', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['No. Antrian', 'Pasien', 'Keluhan', 'Status', 'Aksi'],
            rows: DummyData.pendaftaran.where((p) => p.dokterId == 'DOK001').map((p) => [
              p.id,
              DummyData.pasien.where((ps) => ps.id == p.pasienId).firstOrNull?.nama ?? '-',
              p.keluhan.length > 25 ? '${p.keluhan.substring(0, 25)}...' : p.keluhan,
              p.status,
              'Proses',
            ]).toList(),
            statusMap: DummyData.statusMap,
          ),
        ],
      ),
    );
  }
}
