import 'dart:convert';
import 'dart:io';
import 'package:assement_task/models/task_model.dart';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration _apiTimeout = Duration(seconds: 30);

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return null;
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      throw ApiException('Resource not found', 404);
    } else if (response.statusCode >= 500) {
      throw ApiException(
        'Server error. Please try again later.',
        response.statusCode,
      );
    } else {
      throw ApiException(
        'Request failed with status: ${response.statusCode}',
        response.statusCode,
      );
    }
  }

  ApiException _handleError(dynamic error) {
    if (error is SocketException) {
      return ApiException('Network error. Please check your connection.');
    } else if (error is ApiException) {
      return error;
    } else {
      return ApiException('An unknown error occurred.');
    }
  }

  Future<List<Task>> getTasks() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/todos'))
          .timeout(_apiTimeout);

      final data = _handleResponse(response) as List;
      return data.map((json) => Task.fromJson(json)).toList();
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Task> getTaskById(int id) async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/todos/$id'))
          .timeout(_apiTimeout);

      final data = _handleResponse(response);
      return Task.fromJson(data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Task> createTask(Task task) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/todos'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode(task.toJson()),
          )
          .timeout(_apiTimeout);

      final data = _handleResponse(response);
      return Task.fromJson(data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Task> updateTask(int id, Task task) async {
    try {
      final response = await http
          .put(
            Uri.parse('$_baseUrl/todos/$id'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode(task.toJson()),
          )
          .timeout(_apiTimeout);

      final data = _handleResponse(response);
      return Task.fromJson(data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Task> patchTask(int id, Map<String, dynamic> updates) async {
    try {
      final response = await http
          .patch(
            Uri.parse('$_baseUrl/todos/$id'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode(updates),
          )
          .timeout(_apiTimeout);

      final data = _handleResponse(response);
      return Task.fromJson(data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> deleteTask(int id) async {
    try {
      final response = await http
          .delete(Uri.parse('$_baseUrl/todos/$id'))
          .timeout(_apiTimeout);

      _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (email.isNotEmpty && password.length >= 6) {
      return true;
    }

    return false;
  }
}
