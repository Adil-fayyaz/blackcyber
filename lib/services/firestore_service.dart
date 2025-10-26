import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/message_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _usersCollection => _firestore.collection('users');
  CollectionReference get _groupChatCollection =>
      _firestore.collection('group_chat');
  CollectionReference get _privateChatsCollection =>
      _firestore.collection('private_chats');

  // ===== USER MANAGEMENT =====

  /// Registra nuovo utente
  Future<UserModel?> registerUser({
    required String androidId,
    required String name,
    required String deviceModel,
    required String country,
  }) async {
    try {
      final userDoc = await _usersCollection.add({
        'android_id': androidId,
        'name': name,
        'device_model': deviceModel,
        'country': country,
        'approved': false,
        'timestamp': FieldValue.serverTimestamp(),
      });

      final doc = await userDoc.get();
      return UserModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
    } catch (e) {
      print('Errore registrazione: $e');
      return null;
    }
  }

  /// Ottieni utente tramite Android ID
  Future<UserModel?> getUserByAndroidId(String androidId) async {
    try {
      final querySnapshot = await _usersCollection
          .where('android_id', isEqualTo: androidId)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final doc = querySnapshot.docs.first;
        return UserModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      print('Errore recupero utente: $e');
      return null;
    }
  }

  /// Ottieni tutti gli utenti approvati
  Stream<List<UserModel>> getApprovedUsers() {
    return _usersCollection
        .where('approved', isEqualTo: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => UserModel.fromMap(
                  doc.data() as Map<String, dynamic>,
                  doc.id,
                ),
              )
              .toList(),
        );
  }

  // ===== GROUP CHAT =====

  Stream<List<MessageModel>> getGroupMessages() {
    return _groupChatCollection
        .orderBy('timestamp', descending: true)
        .limit(100)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => MessageModel.fromMap(
                  doc.data() as Map<String, dynamic>,
                  doc.id,
                ),
              )
              .toList(),
        );
  }

  Future<void> sendGroupMessage(MessageModel message) async {
    await _groupChatCollection.add(message.toMap());
  }

  // ===== PRIVATE CHAT =====

  Stream<List<MessageModel>> getPrivateMessages(String chatId) {
    return _privateChatsCollection
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(100)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => MessageModel.fromMap(
                  doc.data(),
                  doc.id,
                ),
              )
              .toList(),
        );
  }

  Future<void> sendPrivateMessage(String chatId, MessageModel message) async {
    await _privateChatsCollection
        .doc(chatId)
        .collection('messages')
        .add(message.toMap());
  }
}
