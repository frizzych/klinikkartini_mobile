import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/widgets/app_layout.dart';

class DaftarScreen extends StatelessWidget {
  const DaftarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Daftar Berobat',
      currentRoute: '/pasien/daftar',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Form Pendaftaran', style: AppTextStyle.sectionTitle),
          const SizedBox(height: 6),
          Text('Isi data berikut untuk mendaftar berobat di Klinik Kartini', style: const TextStyle(
            fontSize: 13, color: Color(0xFF6B7280),
          )),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _field('Nama Lengkap', Icons.person_outline, 'Nama Anda')),
              const SizedBox(width: 16),
              Expanded(child: _field('No. HP', Icons.phone_outlined, '08xxxxxxxxxx')),
            ],
          ),
          const SizedBox(height: 16),
          _field('Alamat', Icons.location_on_outlined, 'Alamat lengkap'),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _field('Pilih Dokter', Icons.medical_services_outlined, 'Pilih dokter')),
              const SizedBox(width: 16),
              Expanded(child: _field('Tanggal', Icons.calendar_today, 'Pilih tanggal')),
            ],
          ),
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Keluhan', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF374151))),
              const SizedBox(height: 6),
              TextField(
                maxLines: 4,
                style: const TextStyle(fontSize: 13.5),
                decoration: InputDecoration(
                  hintText: 'Jelaskan keluhan Anda...',
                  hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
                  filled: true, fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                  contentPadding: const EdgeInsets.all(13),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(9),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF5a8a5a), Color(0xFF375737)]),
                    borderRadius: BorderRadius.circular(9),
                    boxShadow: [BoxShadow(color: const Color(0xFF375737).withOpacity(0.3), blurRadius: 16)],
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.send, size: 17, color: Colors.white),
                      SizedBox(width: 8),
                      Text('Daftar Sekarang', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Colors.white)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F9F0),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFC9DCC9)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline, size: 16, color: Color(0xFF375737)),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'Setelah mendaftar, Anda akan mendapatkan nomor antrian. Silakan tunggu panggilan dari dokter.',
                    style: const TextStyle(fontSize: 12.5, color: Color(0xFF375737), height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(String label, IconData icon, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF374151))),
        const SizedBox(height: 6),
        TextField(
          style: const TextStyle(fontSize: 13.5),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, size: 17, color: const Color(0xFF9CA3AF)),
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
            filled: true, fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 11, horizontal: 12),
          ),
        ),
      ],
    );
  }
}
