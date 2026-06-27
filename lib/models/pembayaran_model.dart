class Pembayaran {
  final String id;
  final String pendaftaranId;
  final int totalBayar;
  final String tanggalBayar;
  final String statusPembayaran;

  Pembayaran({
    required this.id,
    required this.pendaftaranId,
    required this.totalBayar,
    required this.tanggalBayar,
    required this.statusPembayaran,
  });
}
