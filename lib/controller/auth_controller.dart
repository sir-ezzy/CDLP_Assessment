import 'package:assement_task/models/user_model.dart';
import 'package:assement_task/services/local_storage.dart';
import 'package:assement_task/utils/app_routes.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';

class AuthController extends GetxController {
  final ApiService _apiService = ApiService();
  final LocalStorage _storageService = LocalStorage();

  final _isLoading = false.obs;
  final _isAuthenticated = false.obs;
  final Rx<User?> _user = Rx<User?>(null);
  final _error = ''.obs;

  bool get isLoading => _isLoading.value;
  bool get isAuthenticated => _isAuthenticated.value;
  User? get user => _user.value;
  String get error => _error.value;

  @override
  void onInit() {
    super.onInit();
    _checkLoginState();
  }

  void _checkLoginState() {
    final isLoggedIn = _storageService.getLoginState();

    if (isLoggedIn) {
      final user = _storageService.getUser();

      if (user != null) {
        _isAuthenticated.value = true;
        _user.value = user;
      }
    }
  }

  Future<void> login(String email, String password) async {
    _isLoading.value = true;
    _error.value = '';

    try {
      final success = await _apiService.login(email, password);

      if (success) {
        final name = _getNameFromEmail(email);
        final user = User(email: email, name: name);

        await _storageService.saveLoginState(true);
        await _storageService.saveUser(user);

        _isAuthenticated.value = true;
        _user.value = user;

        Get.snackbar(
          'Success',
          'Login successful!',
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.offAllNamed(AppRoutes.dashboardPage);
      } else {
        _error.value = 'Invalid credentials';
        Get.snackbar(
          'Error',
          'Invalid credentials',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      // _error.value = e.toString();
      // Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _storageService.clearAuthData();
    _isAuthenticated.value = false;
    _user.value = null;

    Get.snackbar(
      'Success',
      'Logged out successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  String _getNameFromEmail(String email) {
    final username = email.split('@')[0];
    return username
        .split('.')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }
}
