import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';

class RiwayatScreen extends StatelessWidget {
  const RiwayatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Rekam Medis Saya',
      currentRoute: '/pasien/riwayat',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F9F0),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFC9DCC9)),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, size: 16, color: Color(0xFF375737)),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'Berikut adalah riwayat rekam medis dan resep Anda di Klinik Kartini.',
                    style: const TextStyle(fontSize: 12.5, color: Color(0xFF375737)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text('Resep & Diagnosa', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['Dokter', 'Diagnosa', 'Resep', 'Tanggal'],
            rows: DummyData.resep.where((r) => r.pasienId == 'PS001').map((r) => [
              DummyData.users.where((u) => u.id == r.dokterId).firstOrNull?.nama ?? '-',
              r.diagnosa.length > 30 ? '${r.diagnosa.substring(0, 30)}...' : r.diagnosa,
              r.obat.length > 30 ? '${r.obat.substring(0, 30)}...' : r.obat,
              r.tanggalResep,
            ]).toList(),
          ),
          const SizedBox(height: 24),
          Text('Riwayat Pendaftaran', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['No. Daftar', 'Dokter', 'Tanggal', 'Status'],
            rows: DummyData.pendaftaran.where((p) => p.pasienId == 'PS001').take(10).map((p) => [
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
