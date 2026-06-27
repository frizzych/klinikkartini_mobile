import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';

class AntrianPasienScreen extends StatelessWidget {
  const AntrianPasienScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final antrian = DummyData.pendaftaran.where((p) => p.pasienId == 'PS001').toList();

    return AppLayout(
      title: 'Antrian Saya',
      currentRoute: '/pasien/antrian',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF1F311F), Color(0xFF0B1A0C)]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Icon(Icons.confirmation_number, size: 42, color: Color(0xFFB8E8BB)),
                  const SizedBox(height: 10),
                  const Text('Nomor Antrian Anda', style: TextStyle(fontSize: 13, color: Color(0xFFB8E8BB))),
                  const SizedBox(height: 4),
                  Text(antrian.isNotEmpty ? antrian.last.id : '-', style: const TextStyle(
                    fontSize: 36, fontWeight: FontWeight.w800, color: Colors.white,
                    letterSpacing: 3,
                  )),
                  const SizedBox(height: 4),
                  Text(antrian.isNotEmpty ? antrian.last.status.toUpperCase() : 'TIDAK ADA ANTRIAN', style: TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w700,
                    color: antrian.isNotEmpty ? const Color(0xFF6EE7B7) : const Color(0xFF9CA3AF),
                    letterSpacing: 1.2,
                  )),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('Riwayat Antrian', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          AppTable(
            columns: const ['No. Daftar', 'Dokter', 'Tanggal', 'Status'],
            rows: antrian.reversed.take(10).map((p) => [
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
