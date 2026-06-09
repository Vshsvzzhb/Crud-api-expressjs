import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../services/api_service.dart';

class StudentViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Student> _students = [];
  bool _isLoading = false;
  String _errorMessage = '';
  String _searchQuery = '';

  List<Student> get students => _students;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  List<Student> get filteredStudents {
    if (_searchQuery.isEmpty) return _students;
    return _students.where((student) =>
        student.nama.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> fetchStudents() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _students = await _apiService.getStudents();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addStudent(Student student) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _apiService.addStudent(student);
      await fetchStudents();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateStudent(int id, Student student) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _apiService.updateStudent(id, student);
      await fetchStudents();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteStudent(int id) async {
    try {
      await _apiService.deleteStudent(id);
      await fetchStudents();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
}
