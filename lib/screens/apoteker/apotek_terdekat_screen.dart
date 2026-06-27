import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';

class ApotekTerdekatScreen extends StatelessWidget {
  const ApotekTerdekatScreen({super.key});

  final List<Map<String, dynamic>> _apotek = const [
    {'nama': 'Apotek Kimia Farma', 'jarak': '1.2 km', 'alamat': 'Jl. Merdeka No. 45', 'jam': '08:00 - 21:00', 'telp': '0812-3456-7890'},
    {'nama': 'Apotek Century Med', 'jarak': '2.5 km', 'alamat': 'Jl. Sudirman No. 12', 'jam': '07:00 - 22:00', 'telp': '0812-3456-7891'},
    {'nama': 'Apotek Sehat', 'jarak': '3.0 km', 'alamat': 'Jl. Ahmad Yani No. 78', 'jam': '08:00 - 20:00', 'telp': '0812-3456-7892'},
    {'nama': 'Apotek Mitra Keluarga', 'jarak': '3.8 km', 'alamat': 'Jl. Diponegoro No. 33', 'jam': '24 Jam', 'telp': '0812-3456-7893'},
  ];

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Apotek Terdekat',
      currentRoute: '/apoteker/apotekterdekat',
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
                    'Berikut adalah daftar apotek terdekat dengan klinik. Anda dapat menebus resep di apotek-apotek ini.',
                    style: const TextStyle(fontSize: 12.5, color: Color(0xFF375737)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text('Daftar Apotek', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 12),
          ..._apotek.map((a) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F9F0),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.local_pharmacy, color: Color(0xFF5a8a5a), size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(a['nama'] as String, style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF111827),
                          )),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.near_me, size: 12, color: Color(0xFF059669)),
                                const SizedBox(width: 4),
                                Text(a['jarak'] as String, style: const TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF059669),
                                )),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(a['alamat'] as String, style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280))),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Icon(Icons.access_time, size: 13, color: Colors.grey[400]),
                          const SizedBox(width: 5),
                          Text(a['jam'] as String, style: const TextStyle(fontSize: 12, color: Color(0xFF9CA3AF))),
                          const SizedBox(width: 14),
                          Icon(Icons.phone, size: 13, color: Colors.grey[400]),
                          const SizedBox(width: 5),
                          Text(a['telp'] as String, style: const TextStyle(fontSize: 12, color: Color(0xFF9CA3AF))),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
