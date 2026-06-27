class Resep {
  final String id;
  final String pasienId;
  final String dokterId;
  final String diagnosa;
  final String obat;
  final String tanggalResep;

  Resep({
    required this.id,
    required this.pasienId,
    required this.dokterId,
    required this.diagnosa,
    required this.obat,
    required this.tanggalResep,
  });
}
