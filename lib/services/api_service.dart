import '../models/student.dart';
import 'local_db_service.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://10.0.2.2/student-api/students.php';
  final LocalDBService _localDb = LocalDBService();

  Future<List<Student>> getStudents() async {
    try {
      final res = await http.get(Uri.parse(baseUrl)).timeout(
        const Duration(seconds: 5),
        onTimeout: () => throw Exception('Server timeout'),
      );
      
      if (res.statusCode == 200 && res.body.isNotEmpty && res.body != 'null') {
        final List data = json.decode(res.body);
        final students = data.map((e) => Student.fromJson(e)).toList();
        await _syncFromServer(students);
        return students;
      }
    } catch (e) {
      // Server unavailable, use local data
    }
    
    return await getLocalStudents();
  }

  Future<void> _syncFromServer(List<Student> serverStudents) async {
    final localData = await LocalDBService.getStudents();
    final localStudents = localData.map((e) => Student.fromLocalDb(e)).toList();
    
    for (var serverStudent in serverStudents) {
      final existsLocally = localStudents.any((s) => s.id == serverStudent.id);
      if (!existsLocally) {
        await LocalDBService.insertStudent(serverStudent.toJson());
      }
    }
  }

  Future<List<Student>> getLocalStudents() async {
    final data = await LocalDBService.getStudents();
    return data.map((e) => Student.fromLocalDb(e)).toList();
  }

  Future<Student?> getStudent(int id) async {
    try {
      final res = await http.get(Uri.parse('$baseUrl?id=$id')).timeout(
        const Duration(seconds: 5),
      );
      return Student.fromJson(json.decode(res.body));
    } catch (e) {
      final data = await LocalDBService.getStudents();
      final students = data.map((e) => Student.fromLocalDb(e)).toList();
      try {
        return students.firstWhere((s) => s.id == id);
      } catch (_) {
        return null;
      }
    }
  }

  Future<void> addStudent(Student student) async {
    await LocalDBService.insertStudent(student.toJson());
    try {
      await http.post(
        Uri.parse(baseUrl),
        body: json.encode(student.toJson()),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 5));
      await LocalDBService.updateStudent(student.id, {'is_synced': 1});
    } catch (e) {
      // Saved locally, will sync later
    }
  }

  Future<void> updateStudent(Student student) async {
    await LocalDBService.updateStudent(student.id, student.toJson());
    try {
      await http.put(
        Uri.parse(baseUrl),
        body: json.encode(student.toJson()),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 5));
      await LocalDBService.updateStudent(student.id, {'is_synced': 1});
    } catch (e) {
      // Updated locally, will sync later
    }
  }

  Future<void> deleteStudent(int id) async {
    await LocalDBService.deleteStudent(id);
    try {
      await http.delete(Uri.parse('$baseUrl?id=$id')).timeout(
        const Duration(seconds: 5),
      );
    } catch (e) {
      // Deleted locally
    }
  }
}