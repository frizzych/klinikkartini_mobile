class Pendaftaran {
  final String id;
  final String pasienId;
  final String dokterId;
  final String keluhan;
  final String tanggalDaftar;
  final String status;

  Pendaftaran({
    required this.id,
    required this.pasienId,
    required this.dokterId,
    this.keluhan = '',
    required this.tanggalDaftar,
    required this.status,
  });
}
