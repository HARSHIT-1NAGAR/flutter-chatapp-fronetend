import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/api_service.dart';


class AuthController extends GetxController{

  var isLoading = false.obs;
  var isLoggedIn = false.obs;


  Future<void> login(String email, String password) async {
    isLoading.value = true;

    final res = await ApiService.post('/auth/login', {
      'email': email,
      'password': password,
    });

    if (res['token'] != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', res['token']);
      isLoggedIn.value = true;
      Get.offAllNamed('/chats');
    }

    isLoading.value = false;
  }

  Future<void> register(String name, String email, String password) async {
    isLoading.value = true;

    final res = await ApiService.post('/auth/register', {
      'name': name,
      'email': email,
      'password': password,
    });

    if (res['token'] != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', res['token']);
      isLoggedIn.value = true;
      Get.offAllNamed('/chats');

    }
    isLoading.value = false;

  }










  }
