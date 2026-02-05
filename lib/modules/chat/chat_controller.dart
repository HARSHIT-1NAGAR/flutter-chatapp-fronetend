import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../core/api_service.dart';

class ChatController extends GetxController {
  var isLoading = false.obs;
  var chatList = [].obs;

  @override
  void onInit() {
    fetchChats();
    super.onInit();
  }

  Future<void> fetchChats() async {
    try {
      isLoading.value = true;

      final res = await ApiService.get('/chat');

      if (res is List) {
        chatList.value = res;
      } else {
        chatList.clear();
        Get.snackbar('Error', res['message'] ?? 'Failed to load chats');
      }
    } catch (e) {
      Get.snackbar('Error', 'Server error');
    } finally {
      isLoading.value = false;
    }
  }
}
