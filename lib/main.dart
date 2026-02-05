import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'modules/auth/login_view.dart';
import 'modules/chat/chat_list_view.dart';
import 'core/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final loggedIn = await AuthService.isLoggedIn();

  runApp(MyApp(isLoggedIn: loggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: isLoggedIn ? '/chats' : '/',
      getPages: [
        GetPage(name: '/', page: () => LoginView()),
        GetPage(name: '/chats', page: () => ChatListView()),
      ],
    );
  }
}
