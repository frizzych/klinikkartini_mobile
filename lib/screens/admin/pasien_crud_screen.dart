import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';
import 'package:klinikkartini_mobile/widgets/app_table.dart';

class PasienCRUDScreen extends StatefulWidget {
  const PasienCRUDScreen({super.key});

  @override
  State<PasienCRUDScreen> createState() => _PasienCRUDScreenState();
}

class _PasienCRUDScreenState extends State<PasienCRUDScreen> {
  final _searchCtrl = TextEditingController();
  String _search = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = DummyData.pasien.where((p) {
      if (_search.isEmpty) return true;
      final q = _search.toLowerCase();
      return p.nama.toLowerCase().contains(q) || p.id.toLowerCase().contains(q) || p.noHp.contains(q);
    }).toList();

    return AppLayout(
      title: 'Manajemen Pasien',
      currentRoute: '/admin/pasien',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  style: const TextStyle(fontSize: 13.5, color: Color(0xFF111827)),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search, size: 18, color: Color(0xFF9CA3AF)),
                    hintText: 'Cari pasien (nama/ID/no. HP)...',
                    hintStyle: const TextStyle(fontSize: 13.5, color: Color(0xFF9CA3AF)),
                    filled: true, fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                      borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                      borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  ),
                  onChanged: (v) => setState(() => _search = v),
                ),
              ),
              const SizedBox(width: 12),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(9),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFF5a8a5a), Color(0xFF375737)]),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.add, size: 17, color: Colors.white),
                        SizedBox(width: 7),
                        Text('Tambah', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12.5)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text('${filtered.length} pasien ditemukan', style: const TextStyle(
            fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF6B7280),
          )),
          const SizedBox(height: 10),
          AppTable(
            columns: const ['ID', 'Nama', 'No. HP', 'Jenis Kelamin', 'Aksi'],
            rows: filtered.map((p) => [
              p.id,
              p.nama,
              p.noHp,
              p.jenisKelamin,
              'Edit | Hapus',
            ]).toList(),
          ),
        ],
      ),
    );
  }
}
