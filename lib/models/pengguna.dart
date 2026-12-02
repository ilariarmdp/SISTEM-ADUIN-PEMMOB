class Pengguna {
  final int id;
  final String username;
  final String nama;
  final String peran; // mahasiswa | prodi | fakultas
  final String? email;
  final String? angkatan;
  final int? idProdi;
  final int idFakultas;
  final String? namaProdi;
  final String namaFakultas;

  Pengguna({
    required this.id,
    required this.username,
    required this.nama,
    required this.peran,
    this.email,
    this.angkatan,
    this.idProdi,
    required this.idFakultas,
    this.namaProdi,
    required this.namaFakultas,
  });

  factory Pengguna.fromJson(Map<String, dynamic> j) => Pengguna(
    id: int.parse('${j['id_pengguna']}'),
    username: j['username'],
    nama: j['nama'],
    peran: j['peran'],
    email: j['email'],
    angkatan: j['angkatan'],
    idProdi: j['id_prodi'] == null ? null : int.parse('${j['id_prodi']}'),
    idFakultas: int.parse('${j['id_fakultas']}'),
    namaProdi: j['nama_prodi'],
    namaFakultas: j['nama_fakultas'],
  );

  Map<String, dynamic> toJson() => {
    'id_pengguna': id,
    'username': username,
    'nama': nama,
    'peran': peran,
    'email': email,
    'angkatan': angkatan,
    'id_prodi': idProdi,
    'id_fakultas': idFakultas,
    'nama_prodi': namaProdi,
    'nama_fakultas': namaFakultas,
  };
}