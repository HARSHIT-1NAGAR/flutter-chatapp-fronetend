import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'chat_controller.dart';

class ChatListView extends StatelessWidget {
  ChatListView({super.key});

  final ChatController chatController = Get.put(ChatController());

  String getChatName(List users) {
    // TEMP logic: show first user name
    return users.isNotEmpty ? users[0]['name'] : 'Unknown';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => chatController.fetchChats(),
          ),
        ],
      ),
      body: Obx(() {
        if (chatController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (chatController.chatList.isEmpty) {
          return const Center(child: Text('No chats yet'));
        }

        return ListView.builder(
          itemCount: chatController.chatList.length,
          itemBuilder: (context, index) {
            final chat = chatController.chatList[index];
            final users = chat['users'];
            final lastMsg = chat['latestMessage'];

            return ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(getChatName(users)),
              subtitle: Text(
                lastMsg != null ? lastMsg['content'] : 'No messages yet',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () {
                // NEXT STEP: open chat screen
                Get.toNamed('/chat', arguments: chat);
              },
            );
          },
        );
      }),
    );
  }
}
