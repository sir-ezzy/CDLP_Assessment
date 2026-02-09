import 'package:assement_task/models/task_model.dart';
import 'package:assement_task/services/local_storage.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';

class TasksController extends GetxController {
  final ApiService _apiService = ApiService();
  final LocalStorage _storageService = LocalStorage();

  final _isLoading = false.obs;
  final _isRefreshing = false.obs;
  final RxList<Task> _tasks = <Task>[].obs;
  final _error = ''.obs;

  bool get isLoading => _isLoading.value;
  bool get isRefreshing => _isRefreshing.value;
  List<Task> get tasks => _tasks;
  String get error => _error.value;

  @override
  void onInit() {
    super.onInit();
    _loadCachedTasks();
    fetchTasks();
  }

  void _loadCachedTasks() {
    final cachedTasks = _storageService.getTasks();
    if (cachedTasks.isNotEmpty) {
      _tasks.value = cachedTasks;
    }
  }

  Future<void> _cacheTasks(List<Task> tasks) async {
    try {
      await _storageService.saveTasks(tasks);
    } catch (e) {
      // Log error
    }
  }

  Future<void> fetchTasks() async {
    _isLoading.value = true;
    _error.value = '';

    try {
      final tasks = await _apiService.getTasks();

      await _cacheTasks(tasks);

      _tasks.value = tasks;
    } catch (e) {
      _error.value = e.toString();
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> refreshTasks() async {
    _isRefreshing.value = true;

    try {
      final tasks = await _apiService.getTasks();

      await _cacheTasks(tasks);

      _tasks.value = tasks;
    } catch (e) {
      _error.value = e.toString();
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      _isRefreshing.value = false;
    }
  }

  Future<Task?> getTaskById(int id) async {
    try {
      final task = await _apiService.getTaskById(id);
      return task;
    } catch (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
      return null;
    }
  }

  Future<bool> createTask(Task task) async {
    try {
      final newTask = await _apiService.createTask(task);

      _tasks.insert(0, newTask);

      await _storageService.saveTask(newTask);

      Get.snackbar(
        'Success',
        'Task created successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );

      return true;
    } catch (e) {
      _error.value = e.toString();
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
      return false;
    }
  }

  Future<bool> updateTask(int id, Task task) async {
    try {
      final updatedTask = await _apiService.updateTask(id, task);

      final index = _tasks.indexWhere((t) => t.id == id);
      if (index != -1) {
        _tasks[index] = updatedTask;
      }

      await _storageService.updateTask(updatedTask);

      Get.snackbar(
        'Success',
        'Task updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );

      return true;
    } catch (e) {
      _error.value = e.toString();
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
      return false;
    }
  }

  Future<void> toggleTaskCompletion(int id) async {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = _tasks[index];
      final updatedTask = task.copyWith(completed: !task.completed);
      _tasks[index] = updatedTask;

      try {
        await _apiService.patchTask(id, {'completed': updatedTask.completed});

        await _storageService.updateTask(updatedTask);
      } catch (e) {
        _tasks[index] = task;
        Get.snackbar(
          'Error',
          e.toString(),
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  }

  Future<bool> deleteTask(int id) async {
    try {
      await _apiService.deleteTask(id);

      _tasks.removeWhere((t) => t.id == id);

      await _storageService.deleteTask(id);

      Get.snackbar(
        'Success',
        'Task deleted successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );

      return true;
    } catch (e) {
      _error.value = e.toString();
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
      return false;
    }
  }
}
