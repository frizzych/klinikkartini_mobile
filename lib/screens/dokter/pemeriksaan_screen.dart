import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/models/pendaftaran_model.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';

class PemeriksaanScreen extends StatefulWidget {
  const PemeriksaanScreen({super.key});

  @override
  State<PemeriksaanScreen> createState() => _PemeriksaanScreenState();
}

class _PemeriksaanScreenState extends State<PemeriksaanScreen> {
  Pendaftaran? _selected;
  final _diagnosaCtrl = TextEditingController();
  final _resepCtrl = TextEditingController();

  @override
  void dispose() {
    _diagnosaCtrl.dispose();
    _resepCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final antrian = DummyData.pendaftaran.where((p) => p.dokterId == 'DOK001' && p.status != 'selesai').toList();

    return AppLayout(
      title: 'Pemeriksaan',
      currentRoute: '/dokter/pemeriksaan',
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pilih Pasien', style: AppTextStyle.sectionTitle),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.builder(
                    itemCount: antrian.length,
                    itemBuilder: (_, i) {
                      final p = antrian[i];
                      final pasien = DummyData.pasien.where((ps) => ps.id == p.pasienId).firstOrNull;
                      final aktif = _selected?.id == p.id;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => setState(() => _selected = p),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: aktif ? const Color(0xFFF0F9F0) : Colors.white,
                                border: Border.all(
                                  color: aktif ? const Color(0xFF5a8a5a) : const Color(0xFFE5E7EB),
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: p.status == 'menunggu'
                                        ? const Color(0xFFFEF3C7)
                                        : const Color(0xFFDBEAFE),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Icon(
                                      p.status == 'menunggu' ? Icons.hourglass_empty : Icons.medication,
                                      size: 18,
                                      color: p.status == 'menunggu'
                                        ? const Color(0xFF92400E)
                                        : const Color(0xFF1D4ED8),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(pasien?.nama ?? '-',
                                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: Color(0xFF111827))),
                                        const SizedBox(height: 3),
                                        Text(p.keluhan,
                                          style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: DummyData.statusMap[p.status] ?? const Color(0xFFE5E7EB),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(p.status,
                                      style: TextStyle(
                                        fontSize: 10, fontWeight: FontWeight.w700,
                                        color: p.status == 'menunggu'
                                          ? const Color(0xFF92400E)
                                          : Colors.white,
                                      )),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 3,
            child: _selected == null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.assignment, size: 52, color: Colors.grey[300]),
                      const SizedBox(height: 12),
                      Text('Pilih pasien dari daftar antrian', style: TextStyle(
                        fontSize: 13.5, color: Colors.grey[400],
                      )),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Form Pemeriksaan', style: AppTextStyle.sectionTitle),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF9FAFB),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline, size: 16, color: Color(0xFF6B7280)),
                            const SizedBox(width: 8),
                            Text('Pasien: ${DummyData.pasien.where((ps) => ps.id == _selected!.pasienId).firstOrNull?.nama ?? '-'} | No. ${_selected!.id}'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text('Diagnosa', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF374151))),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _diagnosaCtrl,
                        maxLines: 3,
                        style: const TextStyle(fontSize: 13.5),
                        decoration: InputDecoration(
                          hintText: 'Tulis diagnosa...',
                          hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
                          filled: true, fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(9),
                            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                          ),
                          contentPadding: const EdgeInsets.all(13),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text('Resep Obat', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF374151))),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _resepCtrl,
                        maxLines: 3,
                        style: const TextStyle(fontSize: 13.5),
                        decoration: InputDecoration(
                          hintText: 'Tulis resep...',
                          hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
                          filled: true, fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(9),
                            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                          ),
                          contentPadding: const EdgeInsets.all(13),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(9),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(colors: [Color(0xFF5a8a5a), Color(0xFF375737)]),
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.check, size: 17, color: Colors.white),
                                    SizedBox(width: 7),
                                    Text('Simpan & Selesai', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(9),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: const Color(0xFFE5E7EB)),
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.print, size: 17, color: Color(0xFF374151)),
                                    SizedBox(width: 7),
                                    Text('Cetak Resep', style: TextStyle(color: Color(0xFF374151), fontWeight: FontWeight.w700, fontSize: 13)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
          ),
        ],
      ),
    );
  }
}
