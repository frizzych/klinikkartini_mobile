import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';

class RekamMedisScreen extends StatelessWidget {
  const RekamMedisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Rekam Medis',
      currentRoute: '/dokter/rekammedis',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  style: const TextStyle(fontSize: 13.5),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search, size: 18, color: Color(0xFF9CA3AF)),
                    hintText: 'Cari pasien...',
                    hintStyle: const TextStyle(fontSize: 13.5, color: Color(0xFF9CA3AF)),
                    filled: true, fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                      borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.filter_list, size: 17, color: Color(0xFF375737)),
                    SizedBox(width: 6),
                    Text('Filter', style: TextStyle(fontSize: 12.5, color: Color(0xFF375737), fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          AppTable(
            columns: const ['Pasien', 'Diagnosa', 'Resep', 'Tanggal'],
            rows: DummyData.resep.map((r) => [
              DummyData.pasien.where((ps) => ps.id == r.pasienId).firstOrNull?.nama ?? '-',
              r.diagnosa.length > 35 ? '${r.diagnosa.substring(0, 35)}...' : r.diagnosa,
              r.obat.length > 35 ? '${r.obat.substring(0, 35)}...' : r.obat,
              r.tanggalResep,
            ]).toList(),
          ),
        ],
      ),
    );
  }
}
