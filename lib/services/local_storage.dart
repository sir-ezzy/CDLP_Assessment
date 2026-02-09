import 'dart:convert';
import 'package:assement_task/models/task_model.dart';
import 'package:assement_task/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static final LocalStorage _instance = LocalStorage._internal();
  factory LocalStorage() => _instance;
  LocalStorage._internal();

  late SharedPreferences _prefs;

  // Storage Keys
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _userEmailKey = 'user_email';
  static const String _userNameKey = 'user_name';
  static const String _themeModeKey = 'theme_mode';
  static const String _cachedTasksKey = 'cached_tasks';
  static const String _cacheTimestampKey = 'cache_timestamp';

  // Initialize SharedPreferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ==================== Authentication Methods ====================

  Future<void> saveLoginState(bool isLoggedIn) async {
    await _prefs.setBool(_isLoggedInKey, isLoggedIn);
  }

  bool getLoginState() {
    return _prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<void> saveUser(User user) async {
    await _prefs.setString(_userEmailKey, user.email);
    await _prefs.setString(_userNameKey, user.name);
  }

  User? getUser() {
    final email = _prefs.getString(_userEmailKey);
    final name = _prefs.getString(_userNameKey);

    if (email != null && name != null) {
      return User(email: email, name: name);
    }

    return null;
  }

  Future<void> clearAuthData() async {
    await _prefs.remove(_isLoggedInKey);
    await _prefs.remove(_userEmailKey);
    await _prefs.remove(_userNameKey);
  }

  // ==================== Tasks Methods ====================

  Future<void> saveTasks(List<Task> tasks) async {
    final tasksJson = tasks.map((task) => task.toJson()).toList();
    final tasksString = json.encode(tasksJson);
    await _prefs.setString(_cachedTasksKey, tasksString);
    await saveCacheTimestamp();
  }

  List<Task> getTasks() {
    final tasksString = _prefs.getString(_cachedTasksKey);
    if (tasksString == null) return [];

    try {
      final List<dynamic> tasksJson = json.decode(tasksString);
      return tasksJson.map((json) => Task.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveTask(Task task) async {
    final tasks = getTasks();
    final index = tasks.indexWhere((t) => t.id == task.id);

    if (index != -1) {
      tasks[index] = task;
    } else {
      tasks.add(task);
    }

    await saveTasks(tasks);
  }

  Task? getTask(int id) {
    final tasks = getTasks();
    try {
      return tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> deleteTask(int id) async {
    final tasks = getTasks();
    tasks.removeWhere((task) => task.id == id);
    await saveTasks(tasks);
  }

  Future<void> updateTask(Task task) async {
    await saveTask(task);
  }

  // ==================== Settings Methods ====================

  Future<void> saveThemeMode(String mode) async {
    await _prefs.setString(_themeModeKey, mode);
  }

  String getThemeMode() {
    return _prefs.getString(_themeModeKey) ?? 'system';
  }

  // ==================== Cache Methods ====================

  Future<void> saveCacheTimestamp() async {
    await _prefs.setString(
      _cacheTimestampKey,
      DateTime.now().toIso8601String(),
    );
  }

  DateTime? getCacheTimestamp() {
    final timestamp = _prefs.getString(_cacheTimestampKey);
    return timestamp != null ? DateTime.parse(timestamp) : null;
  }

  bool isCacheValid({Duration validDuration = const Duration(hours: 1)}) {
    final timestamp = getCacheTimestamp();
    if (timestamp == null) return false;

    final now = DateTime.now();
    return now.difference(timestamp) < validDuration;
  }

  // ==================== Clear All Data ====================

  Future<void> clearAll() async {
    await _prefs.clear();
  }

  // ==================== Getters ====================

  SharedPreferences get prefs => _prefs;
}
