import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/chat_service.dart';
import '../services/auth_service.dart';
import '../widgets/user_list_drawer.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input.dart';

class GroupChatScreen extends StatefulWidget {
  const GroupChatScreen({super.key});

  @override
  State<GroupChatScreen> createState() => _GroupChatScreenState();
}

class _GroupChatScreenState extends State<GroupChatScreen> {
  @override
  Widget build(BuildContext context) {
    final chatService = context.watch<ChatService>();
    final authService = context.watch<AuthService>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Black Cyber - Chat di Gruppo'),
        backgroundColor: const Color(0xFF000000),
        foregroundColor: const Color(0xFF00FF88),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Info Utente'),
                  content: Text(
                    'Nome: ${authService.currentUser?.name}\n'
                    'Device ID: ${authService.deviceId}\n'
                    'Modello: ${authService.deviceModel}',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      drawer: const UserListDrawer(),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: chatService.getGroupMessages(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF00FF88),
                      ),
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(child: Text('Errore: ${snapshot.error}'));
                }

                final messages = snapshot.data ?? [];

                if (messages.isEmpty) {
                  return const Center(
                    child: Text(
                      'Nessun messaggio. Inizia la conversazione!',
                      style: TextStyle(color: Colors.white70),
                    ),
                  );
                }

                return ListView.builder(
                  reverse: true,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    final isMe =
                        message.sender == authService.currentUser?.name;

                    return MessageBubble(message: message, isMe: isMe);
                  },
                );
              },
            ),
          ),
          ChatInput(onSendMessage: chatService.sendGroupMessage),
        ],
      ),
    );
  }
}
