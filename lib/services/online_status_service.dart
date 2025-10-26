import 'package:cloud_firestore/cloud_firestore.dart';

class OnlineStatusService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Imposta utente online
  Future<void> setOnline(String userId) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'is_online': true,
        'last_seen': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('Errore set online: $e');
    }
  }

  /// Imposta utente offline
  Future<void> setOffline(String userId) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'is_online': false,
        'last_seen': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('Errore set offline: $e');
    }
  }

  /// Ascolta status online di un utente
  Stream<bool> getUserOnlineStatus(String userId) {
    return _firestore.collection('users').doc(userId).snapshots().map((doc) {
      if (!doc.exists) return false;
      return doc.data()?['is_online'] ?? false;
    });
  }

  /// Ottieni ultima volta online
  Stream<DateTime?> getUserLastSeen(String userId) {
    return _firestore.collection('users').doc(userId).snapshots().map((doc) {
      if (!doc.exists) return null;
      final timestamp = doc.data()?['last_seen'] as Timestamp?;
      return timestamp?.toDate();
    });
  }
}

