import 'package:cloud_firestore/cloud_firestore.dart';

enum MessageType { text, image, voice }

class MessageModel {
  final String id;
  final String sender;
  final String country;
  final String message;
  final DateTime timestamp;
  final MessageType type;
  final String? mediaUrl;
  final int? audioDuration; // Durata in secondi per messaggi vocali
  final bool? isRead; // Per conferma lettura

  MessageModel({
    required this.id,
    required this.sender,
    required this.country,
    required this.message,
    required this.timestamp,
    this.type = MessageType.text,
    this.mediaUrl,
    this.audioDuration,
    this.isRead = false,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map, String id) {
    return MessageModel(
      id: id,
      sender: map['sender'] ?? '',
      country: map['country'] ?? '',
      message: map['message'] ?? '',
      timestamp: map['timestamp'] != null
          ? (map['timestamp'] as Timestamp).toDate()
          : DateTime.now(),
      type: MessageType.values[map['type'] ?? 0],
      mediaUrl: map['media_url'],
      audioDuration: map['audio_duration'],
      isRead: map['is_read'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'sender': sender,
      'country': country,
      'message': message,
      'timestamp': timestamp,
      'type': type.index,
      'media_url': mediaUrl,
      'audio_duration': audioDuration,
      'is_read': isRead,
    };
  }
}
