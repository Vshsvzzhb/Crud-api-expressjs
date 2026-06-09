import 'package:dio/dio.dart';
import '../models/student_model.dart';

class ApiService {
  final Dio _dio = Dio();
  
  // Jika menggunakan emulator Android, ganti localhost dengan 10.0.2.2
  // Jika menggunakan browser (web), gunakan localhost
  final String baseUrl = 'http://localhost:3000/siswa';

  Future<List<Student>> getStudents() async {
    try {
      final response = await _dio.get(baseUrl);
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => Student.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat data siswa');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> addStudent(Student student) async {
    try {
      await _dio.post(baseUrl, data: student.toJson());
    } catch (e) {
      throw Exception('Gagal menambah siswa: $e');
    }
  }

  Future<void> updateStudent(int id, Student student) async {
    try {
      await _dio.put('$baseUrl/$id', data: student.toJson());
    } catch (e) {
      throw Exception('Gagal update siswa: $e');
    }
  }

  Future<void> deleteStudent(int id) async {
    try {
      await _dio.delete('$baseUrl/$id');
    } catch (e) {
      throw Exception('Gagal menghapus siswa: $e');
    }
  }
}
