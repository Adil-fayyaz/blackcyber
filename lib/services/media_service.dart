import 'dart:io';
import 'package:image_picker/image_picker.dart';

class MediaService {
  final ImagePicker _picker = ImagePicker();

  /// Seleziona immagine dalla galleria
  Future<File?> pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        return File(image.path);
      }
      return null;
    } catch (e) {
      print('Errore selezione immagine: $e');
      return null;
    }
  }

  /// Scatta foto dalla camera
  Future<File?> takePhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (photo != null) {
        return File(photo.path);
      }
      return null;
    } catch (e) {
      print('Errore scatto foto: $e');
      return null;
    }
  }

  /// Registra messaggio vocale (PLACEHOLDER - Coming Soon!)
  Future<File?> recordVoiceMessage() async {
    print('Voice recording coming soon!');
    return null;
  }

  /// Ferma registrazione (PLACEHOLDER)
  Future<String?> stopRecording() async {
    return null;
  }

  /// Controlla se sta registrando (PLACEHOLDER)
  Future<bool> isRecording() async {
    return false;
  }

  /// Cancella registrazione (PLACEHOLDER)
  Future<void> cancelRecording() async {
    print('Cancel recording');
  }
}
