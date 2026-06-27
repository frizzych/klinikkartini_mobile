import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/models/user_model.dart';
import 'package:klinikkartini_mobile/models/pasien_model.dart';
import 'package:klinikkartini_mobile/models/pendaftaran_model.dart';
import 'package:klinikkartini_mobile/models/pembayaran_model.dart';
import 'package:klinikkartini_mobile/models/resep_model.dart';
import 'package:klinikkartini_mobile/models/stok_obat_model.dart';

class DummyData {
  static final Map<String, Color> statusMap = {
    'menunggu': const Color(0xFFFEF3C7),
    'diproses': const Color(0xFFDBEAFE),
    'selesai': const Color(0xFFD1FAE5),
    'lunas': const Color(0xFFD1FAE5),
    'pending': const Color(0xFFFEF3C7),
    'sukses': const Color(0xFFD1FAE5),
  };

  static final users = <UserModel>[
    UserModel(
      id: 'ADM001', nama: 'Admin Utama', username: 'admin',
      password: 'admin123', role: 'admin',
    ),
    UserModel(
      id: 'DOK001', nama: 'Dr. Budi Santoso', username: 'dokter',
      password: 'dokter123', role: 'dokter',
      spesialis: 'Umum', jadwal: 'Senin-Jumat 08:00-16:00',
    ),
    UserModel(
      id: 'PSL001', nama: 'Siti Rahma', username: 'pasien',
      password: 'pasien123', role: 'pasien',
      noHp: '08123456789', alamat: 'Jl. Merdeka No. 10, Jakarta',
    ),
    UserModel(
      id: 'APT001', nama: 'Apoteker Sari', username: 'apoteker',
      password: 'apoteker123', role: 'apoteker',
    ),
  ];

  static final pasien = <Pasien>[
    Pasien(id: 'PS001', nama: 'Siti Rahma', jenisKelamin: 'Perempuan', noHp: '08123456789', alamat: 'Jl. Merdeka No. 10', tglLahir: '1995-06-15'),
    Pasien(id: 'PS002', nama: 'Ahmad Rizki', jenisKelamin: 'Laki-laki', noHp: '08781234567', alamat: 'Jl. Sudirman No. 5', tglLahir: '1988-03-22'),
    Pasien(id: 'PS003', nama: 'Dewi Lestari', jenisKelamin: 'Perempuan', noHp: '08561122334', alamat: 'Jl. Gatot Subroto No. 15', tglLahir: '2000-11-08'),
    Pasien(id: 'PS004', nama: 'Bambang Suprapto', jenisKelamin: 'Laki-laki', noHp: '08219876543', alamat: 'Jl. Diponegoro No. 7', tglLahir: '1975-09-30'),
    Pasien(id: 'PS005', nama: 'Rina Amelia', jenisKelamin: 'Perempuan', noHp: '08137778899', alamat: 'Jl. Thamrin No. 22', tglLahir: '2002-01-14'),
  ];

  static final pendaftaran = <Pendaftaran>[
    Pendaftaran(id: 'DFT001', pasienId: 'PS001', dokterId: 'DOK001', keluhan: 'Demam dan sakit kepala sejak 3 hari', tanggalDaftar: '2026-06-27', status: 'menunggu'),
    Pendaftaran(id: 'DFT002', pasienId: 'PS002', dokterId: 'DOK001', keluhan: 'Pusing dan tekanan darah tinggi', tanggalDaftar: '2026-06-27', status: 'diproses'),
    Pendaftaran(id: 'DFT003', pasienId: 'PS003', dokterId: 'DOK001', keluhan: 'Nyeri ulu hati dan mual', tanggalDaftar: '2026-06-26', status: 'selesai'),
    Pendaftaran(id: 'DFT004', pasienId: 'PS004', dokterId: 'DOK001', keluhan: 'Cek kesehatan rutin', tanggalDaftar: '2026-06-26', status: 'selesai'),
    Pendaftaran(id: 'DFT005', pasienId: 'PS005', dokterId: 'DOK001', keluhan: 'Batuk dan pilek', tanggalDaftar: '2026-06-25', status: 'selesai'),
    Pendaftaran(id: 'DFT006', pasienId: 'PS001', dokterId: 'DOK001', keluhan: 'Kontrol demam tifoid', tanggalDaftar: '2026-06-20', status: 'selesai'),
  ];

  static final pembayaran = <Pembayaran>[
    Pembayaran(id: 'BYR001', pendaftaranId: 'DFT001', totalBayar: 150000, tanggalBayar: '2026-06-27', statusPembayaran: 'menunggu'),
    Pembayaran(id: 'BYR002', pendaftaranId: 'DFT002', totalBayar: 250000, tanggalBayar: '2026-06-26', statusPembayaran: 'lunas'),
    Pembayaran(id: 'BYR003', pendaftaranId: 'DFT003', totalBayar: 75000, tanggalBayar: '2026-06-26', statusPembayaran: 'lunas'),
    Pembayaran(id: 'BYR004', pendaftaranId: 'DFT004', totalBayar: 300000, tanggalBayar: '2026-06-25', statusPembayaran: 'lunas'),
    Pembayaran(id: 'BYR005', pendaftaranId: 'DFT005', totalBayar: 120000, tanggalBayar: '2026-06-25', statusPembayaran: 'menunggu'),
  ];

  static final resep = <Resep>[
    Resep(id: 'RSP001', pasienId: 'PS001', dokterId: 'DOK001', diagnosa: 'Demam tifoid', obat: 'Paracetamol 500mg, Amoxicillin 250mg', tanggalResep: '2026-06-27'),
    Resep(id: 'RSP002', pasienId: 'PS002', dokterId: 'DOK001', diagnosa: 'Hipertensi', obat: 'Amlodipine 5mg', tanggalResep: '2026-06-26'),
    Resep(id: 'RSP003', pasienId: 'PS003', dokterId: 'DOK001', diagnosa: 'Maag akut', obat: 'Antasida, Omeprazole 20mg', tanggalResep: '2026-06-26'),
    Resep(id: 'RSP004', pasienId: 'PS004', dokterId: 'DOK001', diagnosa: 'Cek kesehatan', obat: 'Vitamin C', tanggalResep: '2026-06-25'),
    Resep(id: 'RSP005', pasienId: 'PS005', dokterId: 'DOK001', diagnosa: 'ISPA', obat: 'CTM, Dextromethorphan', tanggalResep: '2026-06-25'),
  ];

  static final stokObat = <StokObat>[
    StokObat(kodeObat: 'OBT001', namaObat: 'Paracetamol 500mg', stok: 100, satuan: 'tablet', harga: 5000),
    StokObat(kodeObat: 'OBT002', namaObat: 'Amoxicillin 250mg', stok: 50, satuan: 'kapsul', harga: 8500),
    StokObat(kodeObat: 'OBT003', namaObat: 'Ibuprofen 400mg', stok: 15, satuan: 'tablet', harga: 7000),
    StokObat(kodeObat: 'OBT004', namaObat: 'Vitamin C', stok: 8, satuan: 'tablet', harga: 3000),
    StokObat(kodeObat: 'OBT005', namaObat: 'Amlodipine 5mg', stok: 25, satuan: 'tablet', harga: 12000),
    StokObat(kodeObat: 'OBT006', namaObat: 'Omeprazole 20mg', stok: 3, satuan: 'kapsul', harga: 15000),
    StokObat(kodeObat: 'OBT007', namaObat: 'Antasida', stok: 20, satuan: 'sirup', harga: 10000),
    StokObat(kodeObat: 'OBT008', namaObat: 'CTM', stok: 60, satuan: 'tablet', harga: 2000),
  ];
}
