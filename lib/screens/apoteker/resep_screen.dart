import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';

class ResepScreen extends StatelessWidget {
  const ResepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Resep Obat',
      currentRoute: '/apoteker/resep',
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
                    hintText: 'Cari resep...',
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
                  gradient: const LinearGradient(colors: [Color(0xFF5a8a5a), Color(0xFF375737)]),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.add, size: 17, color: Colors.white),
                    SizedBox(width: 6),
                    Text('Tambah Resep', style: TextStyle(fontSize: 12.5, color: Colors.white, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          AppTable(
            columns: const ['Pasien', 'Diagnosa', 'Obat', 'Tanggal'],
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
