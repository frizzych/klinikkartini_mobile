import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF0B1A0C), Color(0xFF1F311F), Color(0xFF375737)],
                ),
              ),
              padding: const EdgeInsets.all(48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 52, height: 52,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: const Icon(Icons.local_hospital, color: Colors.white, size: 26),
                      ),
                      const SizedBox(width: 14),
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Klinik Kartini', style: GoogleFonts.playfairDisplay(
                          fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white,
                        )),
                        Text('SISTEM INFORMASI MANAJEMEN KLINIK', style: TextStyle(
                          fontSize: 11, color: Colors.white.withOpacity(0.5), letterSpacing: 0.5,
                        )),
                      ]),
                    ],
                  ),
                  const Spacer(),
                  Text('Bergabung dengan\nKlinik Kartini', style: GoogleFonts.playfairDisplay(
                    fontSize: 38, fontWeight: FontWeight.w700, color: Colors.white, height: 1.2,
                  )),
                  const SizedBox(height: 14),
                  Text(
                    'Daftarkan diri Anda sebagai pasien dan nikmati kemudahan layanan kesehatan digital.',
                    style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.75), height: 1.7),
                  ),
                  const SizedBox(height: 32),
                  _step('1', 'Isi data diri lengkap Anda'),
                  const SizedBox(height: 12),
                  _step('2', 'Login dan daftar berobat online'),
                  const SizedBox(height: 12),
                  _step('3', 'Dapatkan nomor antrian otomatis'),
                  const SizedBox(height: 12),
                  _step('4', 'Pantau status & rekam medis digital'),
                  const Spacer(),
                ],
              ),
            ),
          ),
          Container(
            width: 500,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 40),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Buat Akun Baru', style: GoogleFonts.playfairDisplay(
                    fontSize: 26, fontWeight: FontWeight.w700, color: const Color(0xFF1F311F),
                  )),
                  const SizedBox(height: 6),
                  const Text('Daftar sebagai pasien Klinik Kartini', style: TextStyle(fontSize: 13.5, color: Color(0xFF6B7280))),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.greenFaint,
                      border: Border.all(color: const Color(0xFFC9DCC9)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.info_outline, size: 16, color: Color(0xFF375737)),
                        const SizedBox(width: 8),
                        Expanded(child: Text(
                          'Registrasi hanya untuk Pasien. Admin, Dokter, dan Apoteker didaftarkan oleh sistem.',
                          style: const TextStyle(fontSize: 12, color: Color(0xFF375737)),
                        )),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Nama Lengkap', style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF374151))),
                  const SizedBox(height: 6),
                  _input('Nama lengkap sesuai KTP', Icons.person_outline),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('No. HP / WhatsApp', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF374151))),
                          const SizedBox(height: 6),
                          _input('08xxxxxxxxxx', Icons.phone_outlined),
                        ],
                      )),
                      const SizedBox(width: 14),
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Jenis Kelamin', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF374151))),
                          const SizedBox(height: 6),
                          _input('Pilih', Icons.wc_outlined),
                        ],
                      )),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('Alamat Lengkap', style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF374151))),
                  const SizedBox(height: 6),
                  _input('Jl. nama jalan, kota', Icons.location_on_outlined),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Username', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF374151))),
                          const SizedBox(height: 6),
                          _input('Buat username unik', Icons.alternate_email),
                        ],
                      )),
                      const SizedBox(width: 14),
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Password', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF374151))),
                          const SizedBox(height: 6),
                          _input('Min. 6 karakter', Icons.lock_outline, obscure: true),
                        ],
                      )),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(11),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFF5a8a5a), Color(0xFF375737)]),
                            borderRadius: BorderRadius.circular(11),
                            boxShadow: [BoxShadow(
                              color: const Color(0xFF375737).withOpacity(0.35), blurRadius: 24, offset: const Offset(0, 8),
                            )],
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.person_add, size: 18, color: Colors.white),
                              SizedBox(width: 10),
                              Text('Buat Akun Sekarang', style: TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white,
                              )),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: Text.rich(TextSpan(
                      text: 'Sudah punya akun? ',
                      style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                      children: [
                        WidgetSpan(child: GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Text('Login di sini', style: TextStyle(
                            color: Color(0xFF5a8a5a), fontWeight: FontWeight.w700, decoration: TextDecoration.underline,
                          )),
                        )),
                      ],
                    )),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _input(String hint, IconData icon, {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      style: const TextStyle(fontSize: 13.5, color: Color(0xFF111827)),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, size: 16, color: const Color(0xFF9CA3AF)),
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 13.5, color: Color(0xFF9CA3AF)),
        filled: true,
        fillColor: const Color(0xFFFAFAFA),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 11, horizontal: 12),
      ),
    );
  }

  Widget _step(String num, String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 28, height: 28,
            decoration: const BoxDecoration(color: Color(0xFF5a8a5a), shape: BoxShape.circle),
            child: Center(child: Text(num,
              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800),
            )),
          ),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 13, color: Colors.white)),
        ],
      ),
    );
  }
}
