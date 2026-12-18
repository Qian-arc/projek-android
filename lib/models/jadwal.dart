class Jadwal {
  final int? id;
  final String namaMatakuliah;
  final String tanggal;
  final String jam;
  final String ruangan;

  Jadwal({
    this.id,
    required this.namaMatakuliah,
    required this.tanggal,
    required this.jam,
    required this.ruangan,
  });

  factory Jadwal.fromJson(Map<String, dynamic> json) {
    return Jadwal(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id']?.toString() ?? ''),
      namaMatakuliah: (json['nama_matakuliah'] ?? '').toString(),
      tanggal: (json['tanggal'] ?? '').toString(),
      jam: (json['jam'] ?? '').toString(),
      ruangan: (json['ruangan'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama_matakuliah': namaMatakuliah,
      'tanggal': tanggal,
      'jam': jam,
      'ruangan': ruangan,
    };
  }
}