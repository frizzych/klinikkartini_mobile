import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';

class PendaftaranScreen extends StatelessWidget {
  const PendaftaranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Data Pendaftaran',
      currentRoute: '/admin/pendaftaran',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _chip('Semua', true),
              const SizedBox(width: 8),
              _chip('Menunggu', false),
              const SizedBox(width: 8),
              _chip('Diproses', false),
              const SizedBox(width: 8),
              _chip('Selesai', false),
              const Spacer(),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(9),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.download_outlined, size: 17, color: Color(0xFF375737)),
                        SizedBox(width: 6),
                        Text('Export', style: TextStyle(fontSize: 12.5, color: Color(0xFF375737), fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          AppTable(
            columns: const ['No. Daftar', 'Pasien', 'Dokter', 'Tanggal', 'Status'],
            rows: DummyData.pendaftaran.map((p) => [
              p.id,
              DummyData.pasien.where((ps) => ps.id == p.pasienId).firstOrNull?.nama ?? '-',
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

  Widget _chip(String label, bool active) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF375737) : Colors.white,
            border: Border.all(color: active ? const Color(0xFF375737) : const Color(0xFFE5E7EB)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(label, style: TextStyle(
            fontSize: 12, fontWeight: FontWeight.w600,
            color: active ? Colors.white : const Color(0xFF6B7280),
          )),
        ),
      ),
    );
  }
}
