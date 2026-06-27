import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/screens/admin/dashboard_admin_screen.dart';
import 'package:klinikkartini_mobile/screens/admin/laporan_screen.dart';
import 'package:klinikkartini_mobile/screens/admin/pasien_crud_screen.dart';
import 'package:klinikkartini_mobile/screens/admin/pembayaran_screen.dart';
import 'package:klinikkartini_mobile/screens/admin/pendaftaran_screen.dart';
import 'package:klinikkartini_mobile/screens/apoteker/apotek_terdekat_screen.dart';
import 'package:klinikkartini_mobile/screens/apoteker/dashboard_apoteker_screen.dart';
import 'package:klinikkartini_mobile/screens/apoteker/resep_screen.dart';
import 'package:klinikkartini_mobile/screens/apoteker/stok_obat_screen.dart';
import 'package:klinikkartini_mobile/screens/auth/login_screen.dart';
import 'package:klinikkartini_mobile/screens/auth/register_screen.dart';
import 'package:klinikkartini_mobile/screens/dokter/antrian_screen.dart';
import 'package:klinikkartini_mobile/screens/dokter/dashboard_dokter_screen.dart';
import 'package:klinikkartini_mobile/screens/dokter/pemeriksaan_screen.dart';
import 'package:klinikkartini_mobile/screens/dokter/rekam_medis_screen.dart';
import 'package:klinikkartini_mobile/screens/pasien/antrian_pasien_screen.dart';
import 'package:klinikkartini_mobile/screens/pasien/daftar_screen.dart';
import 'package:klinikkartini_mobile/screens/pasien/dashboard_pasien_screen.dart';
import 'package:klinikkartini_mobile/screens/pasien/pembayaran_pasien_screen.dart';
import 'package:klinikkartini_mobile/screens/pasien/riwayat_screen.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';

void main() {
  runApp(const KlinikKartiniApp());
}

class KlinikKartiniApp extends StatelessWidget {
  const KlinikKartiniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Klinik Kartini',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/login',
      onGenerateRoute: (settings) {
        Widget screen;

        switch (settings.name) {
          case '/login':
            screen = const LoginScreen();
            break;
          case '/register':
            screen = const RegisterScreen();
            break;
          case '/admin/dashboard':
            screen = DashboardAdminScreen();
            break;
          case '/admin/pasien':
            screen = const PasienCRUDScreen();
            break;
          case '/admin/pendaftaran':
            screen = const PendaftaranScreen();
            break;
          case '/admin/pembayaran':
            screen = PembayaranScreen();
            break;
          case '/admin/laporan':
            screen = LaporanScreen();
            break;
          case '/dokter/dashboard':
            screen = DashboardDokterScreen();
            break;
          case '/dokter/antrian':
            screen = AntrianScreen();
            break;
          case '/dokter/pemeriksaan':
            screen = const PemeriksaanScreen();
            break;
          case '/dokter/rekammedis':
            screen = const RekamMedisScreen();
            break;
          case '/pasien/dashboard':
            screen = DashboardPasienScreen();
            break;
          case '/pasien/daftar':
            screen = const DaftarScreen();
            break;
          case '/pasien/antrian':
            screen = const AntrianPasienScreen();
            break;
          case '/pasien/riwayat':
            screen = const RiwayatScreen();
            break;
          case '/pasien/pembayaran':
            screen = PembayaranPasienScreen();
            break;
          case '/apoteker/dashboard':
            screen = DashboardApotekerScreen();
            break;
          case '/apoteker/resep':
            screen = const ResepScreen();
            break;
          case '/apoteker/stokobat':
            screen = const StokObatScreen();
            break;
          case '/apoteker/apotekterdekat':
            screen = const ApotekTerdekatScreen();
            break;
          default:
            screen = const LoginScreen();
        }

        return MaterialPageRoute(builder: (_) => screen, settings: settings);
      },
    );
  }
}
