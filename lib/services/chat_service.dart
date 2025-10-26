import '../models/message_model.dart';
import '../models/chat_model.dart';
import '../models/user_model.dart';
import 'firestore_service.dart';
import 'auth_service.dart';

class ChatService {
  final FirestoreService firestoreService;
  final AuthService authService;

  ChatService({required this.firestoreService, required this.authService});

  // ===== CHAT DI GRUPPO GLOBALE =====

  Stream<List<MessageModel>> getGroupMessages() {
    return firestoreService.getGroupMessages();
  }

  Future<void> sendGroupMessage(String text) async {
    final user = authService.currentUser;
    if (user == null) return;

    final message = MessageModel(
      id: '',
      sender: user.name,
      message: text,
      country: user.country,
      timestamp: DateTime.now(),
    );

    await firestoreService.sendGroupMessage(message);
  }

  // ===== CHAT PRIVATA =====

  Stream<List<MessageModel>> getPrivateMessages(String otherUserId) {
    final currentUserId = authService.currentUser?.id;
    if (currentUserId == null) {
      return Stream.value([]);
    }

    final chatId = ChatModel.generateChatId(currentUserId, otherUserId);
    return firestoreService.getPrivateMessages(chatId);
  }

  Future<void> sendPrivateMessage(
    String otherUserId,
    String otherUserName,
    String text,
  ) async {
    final user = authService.currentUser;
    if (user == null) return;

    final chatId = ChatModel.generateChatId(user.id, otherUserId);

    final message = MessageModel(
      id: '',
      sender: user.name,
      country: user.country,
      message: text,
      timestamp: DateTime.now(),
    );

    await firestoreService.sendPrivateMessage(chatId, message);
  }

  // ===== UTENTI =====

  Stream<List<UserModel>> getApprovedUsers() {
    return firestoreService.getApprovedUsers();
  }
}
