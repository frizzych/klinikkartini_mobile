class UserModel {
  final String id;
  final String nama;
  final String username;
  final String password;
  final String role;
  final String? spesialis;
  final String? jadwal;
  final String? noHp;
  final String? alamat;
  final String? jnsKelamin;
  final String? tglLahir;

  UserModel({
    required this.id,
    required this.nama,
    required this.username,
    required this.password,
    required this.role,
    this.spesialis,
    this.jadwal,
    this.noHp,
    this.alamat,
    this.jnsKelamin,
    this.tglLahir,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      nama: json['nama'] ?? '',
      username: json['username'] ?? '',
      password: json['password'] ?? '',
      role: json['role'] ?? '',
      spesialis: json['spesialis'],
      jadwal: json['jadwal'],
      noHp: json['no_hp'],
      alamat: json['alamat'],
      jnsKelamin: json['jns_kelamin'],
      tglLahir: json['tgl_lahir'],
    );
  }
}
