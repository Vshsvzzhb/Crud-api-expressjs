class Student {
  final int? id;
  final String nama;
  final String kelas;
  final String nis;

  Student({
    this.id,
    required this.nama,
    required this.kelas,
    required this.nis,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      nama: json['nama'],
      kelas: json['kelas'],
      nis: json['nis'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'nama': nama,
      'kelas': kelas,
      'nis': nis,
    };
  }
}
