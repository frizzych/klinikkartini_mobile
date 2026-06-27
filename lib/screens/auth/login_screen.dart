import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:klinikkartini_mobile/data/dummy_data.dart';
import 'package:klinikkartini_mobile/models/app_state.dart';
import 'package:klinikkartini_mobile/models/user_model.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';
import 'package:klinikkartini_mobile/screens/auth/register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String _selectedRole = 'admin';
  bool _obscurePassword = true;
  String? _error;

  final _roleOptions = [
    {'role': 'admin', 'icon': Icons.shield_outlined, 'label': 'Admin', 'desc': 'Akses penuh manajemen sistem'},
    {'role': 'dokter', 'icon': Icons.medical_services_outlined, 'label': 'Dokter', 'desc': 'Rekam medis & resep pasien'},
    {'role': 'pasien', 'icon': Icons.person_outline, 'label': 'Pasien', 'desc': 'Jadwal & riwayat kunjungan'},
    {'role': 'apoteker', 'icon': Icons.medication_outlined, 'label': 'Apoteker', 'desc': 'Kelola resep & stok obat'},
  ];

  UserModel? _findUser(String role, String username, String password) {
    return DummyData.users.cast<UserModel?>().firstWhere(
      (u) => u!.role == role && u.username == username && u.password == password,
      orElse: () => null,
    );
  }

  void _login() {
    final username = _usernameCtrl.text.trim();
    final password = _passwordCtrl.text.trim();

    if (username.isEmpty || password.isEmpty) {
      setState(() => _error = 'Username dan password harus diisi.');
      return;
    }

    final user = _findUser(_selectedRole, username, password);
    if (user == null) {
      setState(() => _error = 'Username atau password salah.');
      return;
    }

    AppState.currentUser = user;

    String route;
    switch (user.role) {
      case 'admin': route = '/admin/dashboard'; break;
      case 'dokter': route = '/dokter/dashboard'; break;
      case 'pasien': route = '/pasien/dashboard'; break;
      case 'apoteker': route = '/apoteker/dashboard'; break;
      default: route = '/login';
    }
    Navigator.pushReplacementNamed(context, route);
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final roleDesc = _roleOptions.firstWhere((r) => r['role'] == _selectedRole)['desc'] as String;
    final roleLabel = _roleOptions.firstWhere((r) => r['role'] == _selectedRole)['label'] as String;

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
              padding: const EdgeInsets.all(52),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 52, height: 52,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: const Icon(Icons.favorite_outline, color: Color(0xFFB8E8BB), size: 26),
                      ),
                      const SizedBox(width: 14),
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Klinik Kartini', style: GoogleFonts.playfairDisplay(
                          fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white,
                        )),
                        Text('SISTEM INFORMASI MANAJEMEN', style: TextStyle(
                          fontSize: 10, color: Colors.white.withOpacity(0.42), letterSpacing: 1.3,
                        )),
                      ]),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0x246DBF72),
                      border: Border.all(color: const Color(0x476DBF72)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 7, height: 7,
                          decoration: const BoxDecoration(
                            color: AppColors.greenLight, shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 7),
                        const Text('SISTEM AKTIF \u2014 2026', style: TextStyle(
                          fontSize: 10.5, fontWeight: FontWeight.w700,
                          color: Color(0xFFB8E8BB), letterSpacing: 0.7,
                        )),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Kesehatan Anda,\nPrioritas Kami', style: GoogleFonts.playfairDisplay(
                    fontSize: 42, fontWeight: FontWeight.w700, color: Colors.white, height: 1.18,
                  )),
                  const SizedBox(height: 16),
                  Text(
                    'Platform manajemen klinik modern yang menghubungkan pasien, dokter, apoteker, dan admin dalam satu sistem terintegrasi.',
                    style: TextStyle(fontSize: 14.5, color: Colors.white.withOpacity(0.62), height: 1.8),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      _statCard('10+', 'Dokter Ahli'),
                      const SizedBox(width: 12),
                      _statCard('500+', 'Pasien Aktif'),
                      const SizedBox(width: 12),
                      _statCard('24/7', 'Layanan'),
                    ],
                  ),
                  const Spacer(),
                  Text('Foto: Unsplash \u2014 Medical Clinic', style: TextStyle(
                    fontSize: 10, color: Colors.white.withOpacity(0.28),
                  )),
                ],
              ),
            ),
          ),
          Container(
            width: 460,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 52),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Selamat Datang', style: GoogleFonts.playfairDisplay(
                  fontSize: 30, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
                )),
                const SizedBox(height: 6),
                const Text('Masuk ke sistem sesuai peran Anda', style: TextStyle(
                  fontSize: 13.5, color: Color(0xFF4B5563),
                )),
                const SizedBox(height: 30),
                if (_error != null) Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    border: Border.all(color: const Color(0xFFFECACA)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, size: 17, color: Color(0xFF991B1B)),
                      const SizedBox(width: 9),
                      Text(_error!, style: const TextStyle(fontSize: 13, color: Color(0xFF991B1B))),
                    ],
                  ),
                ),
                if (_error != null) const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: _roleOptions.map((opt) {
                      final isActive = _selectedRole == opt['role'];
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() { _selectedRole = opt['role'] as String; _error = null; }),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            decoration: BoxDecoration(
                              gradient: isActive
                                ? const LinearGradient(colors: [Color(0xFF2D6E31), Color(0xFF1F4A22)])
                                : null,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: isActive
                                ? [BoxShadow(color: AppColors.greenMain.withOpacity(0.38), blurRadius: 8)]
                                : null,
                            ),
                            child: Column(
                              children: [
                                Icon(opt['icon'] as IconData, size: 22,
                                  color: isActive ? const Color(0xFFB8E8BB) : const Color(0xFF9CA3AF),
                                ),
                                const SizedBox(height: 5),
                                Text(opt['label'] as String, style: TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.w700,
                                  color: isActive ? const Color(0xFFD6F0D6) : const Color(0xFF4B5563),
                                )),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 8),
                Text(roleDesc, style: const TextStyle(
                  fontSize: 11.5, color: Color(0xFF9CA3AF),
                ), textAlign: TextAlign.center),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.greenFaint,
                    border: Border.all(color: const Color(0x2E4A8A4E)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, size: 17, color: AppColors.greenMuted),
                      const SizedBox(width: 9),
                      Text.rich(TextSpan(
                        text: 'Login sebagai ',
                        style: const TextStyle(fontSize: 12.5, color: AppColors.greenMain),
                        children: [TextSpan(text: roleLabel, style: const TextStyle(fontWeight: FontWeight.w700))],
                      )),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _field('Username', Icons.person_outline, _usernameCtrl, false),
                const SizedBox(height: 18),
                _field('Password', Icons.lock_outline, _passwordCtrl, true),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _login,
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [Color(0xFF2D6E31), Color(0xFF163018)]),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [BoxShadow(
                            color: AppColors.greenMain.withOpacity(0.38), blurRadius: 8, offset: const Offset(0, 4),
                          )],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.login, size: 19, color: Color(0xFFD6F0D6)),
                            const SizedBox(width: 10),
                            const Text('Log In', style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFFD6F0D6),
                            )),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text('BELUM PUNYA AKUN?', style: TextStyle(
                        fontSize: 11, color: Color(0xFF9CA3AF),
                      )),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                    icon: const Icon(Icons.person_add_outlined, size: 18),
                    label: const Text('Buat Akun Baru (Pasien)'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      foregroundColor: AppColors.greenMain,
                      side: BorderSide(color: AppColors.greenMain.withOpacity(0.25)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                const Spacer(),
                const Center(child: Text('\u00a9 2026 Klinik Kartini \u2014 All rights reserved',
                  style: TextStyle(fontSize: 11.5, color: Color(0xFF9CA3AF)),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(String label, IconData icon, TextEditingController ctrl, bool isPassword) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(
          fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF111827),
        )),
        const SizedBox(height: 7),
        TextField(
          controller: ctrl,
          obscureText: isPassword && _obscurePassword,
          style: const TextStyle(fontSize: 14, color: Color(0xFF111827)),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, size: 18, color: const Color(0xFF9CA3AF)),
            suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(_obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    size: 18, color: const Color(0xFF9CA3AF)),
                  onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                )
              : null,
            hintText: 'Masukkan $label Anda',
            hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
            filled: true,
            fillColor: AppColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.greenMuted),
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 13, horizontal: 14),
          ),
        ),
      ],
    );
  }

  Widget _statCard(String num, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.07),
          border: Border.all(color: Colors.white.withOpacity(0.10)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(num, style: GoogleFonts.plusJakartaSans(
              fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white,
            )),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(
              fontSize: 10.5, color: Colors.white.withOpacity(0.45),
              letterSpacing: 0.7,
            )),
          ],
        ),
      ),
    );
  }
}
