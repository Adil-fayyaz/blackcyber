import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final Uuid _uuid = const Uuid();

  /// Upload foto
  Future<String?> uploadImage(File imageFile) async {
    try {
      final String fileName = '${_uuid.v4()}.jpg';
      final Reference ref = _storage.ref().child('images/$fileName');

      final UploadTask uploadTask = ref.putFile(imageFile);
      final TaskSnapshot snapshot = await uploadTask;

      final String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Errore upload immagine: $e');
      return null;
    }
  }

  /// Upload audio
  Future<String?> uploadAudio(File audioFile) async {
    try {
      final String fileName = '${_uuid.v4()}.m4a';
      final Reference ref = _storage.ref().child('audio/$fileName');

      final UploadTask uploadTask = ref.putFile(audioFile);
      final TaskSnapshot snapshot = await uploadTask;

      final String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Errore upload audio: $e');
      return null;
    }
  }
}

