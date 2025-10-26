import 'package:cloud_firestore/cloud_firestore.dart';

class TypingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Notifica che l'utente sta scrivendo in chat gruppo
  Future<void> setGroupTyping(
    String userId,
    String userName,
    bool isTyping,
  ) async {
    try {
      await _firestore.collection('typing_status').doc('group_chat').set({
        userId: {
          'name': userName,
          'is_typing': isTyping,
          'timestamp': FieldValue.serverTimestamp(),
        },
      }, SetOptions(merge: true));
    } catch (e) {
      print('Errore typing status gruppo: $e');
    }
  }

  /// Notifica che l'utente sta scrivendo in chat privata
  Future<void> setPrivateTyping(
    String chatId,
    String userId,
    String userName,
    bool isTyping,
  ) async {
    try {
      await _firestore.collection('typing_status').doc(chatId).set({
        userId: {
          'name': userName,
          'is_typing': isTyping,
          'timestamp': FieldValue.serverTimestamp(),
        },
      }, SetOptions(merge: true));
    } catch (e) {
      print('Errore typing status privato: $e');
    }
  }

  /// Ascolta chi sta scrivendo nella chat gruppo
  Stream<List<String>> getGroupTyping(String currentUserId) {
    return _firestore
        .collection('typing_status')
        .doc('group_chat')
        .snapshots()
        .map((doc) {
          if (!doc.exists) return [];

          final data = doc.data() as Map<String, dynamic>;
          final List<String> typingUsers = [];

          data.forEach((userId, userData) {
            if (userId != currentUserId && userData['is_typing'] == true) {
              typingUsers.add(userData['name'] as String);
            }
          });

          return typingUsers;
        });
  }

  /// Ascolta chi sta scrivendo nella chat privata
  Stream<String?> getPrivateTyping(String chatId, String currentUserId) {
    return _firestore.collection('typing_status').doc(chatId).snapshots().map((
      doc,
    ) {
      if (!doc.exists) return null;

      final data = doc.data() as Map<String, dynamic>;

      for (var entry in data.entries) {
        if (entry.key != currentUserId && entry.value['is_typing'] == true) {
          return entry.value['name'] as String;
        }
      }

      return null;
    });
  }
}

