import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String name;
  final String androidId;
  final String deviceModel;
  final String country;
  final bool approved;
  final DateTime? timestamp;

  UserModel({
    required this.id,
    required this.name,
    required this.androidId,
    required this.deviceModel,
    required this.country,
    required this.approved,
    this.timestamp,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      id: id,
      name: map['name'] ?? '',
      androidId: map['android_id'] ?? '',
      deviceModel: map['device_model'] ?? '',
      country: map['country'] ?? '',
      approved: map['approved'] ?? false,
      timestamp: map['timestamp'] != null
          ? (map['timestamp'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'android_id': androidId,
      'device_model': deviceModel,
      'country': country,
      'approved': approved,
      'timestamp': timestamp ?? FieldValue.serverTimestamp(),
    };
  }
}
