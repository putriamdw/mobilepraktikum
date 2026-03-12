class ProfileModel {
  final String nama;
  final String nip;
  final String email;
  final String jabatan;
  final String prodi;
  final String noTelp;

  ProfileModel({
    required this.nama,
    required this.nip,
    required this.email,
    required this.jabatan,
    required this.prodi,
    required this.noTelp,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      nama: json['nama'] ?? '',
      nip: json['nip'] ?? '',
      email: json['email'] ?? '',
      jabatan: json['jabatan'] ?? '',
      prodi: json['prodi'] ?? '',
      noTelp: json['noTelp'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'nip': nip,
      'email': email,
      'jabatan': jabatan,
      'prodi': prodi,
      'noTelp': noTelp,
    };
  }
}