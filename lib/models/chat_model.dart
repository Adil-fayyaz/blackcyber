class ChatModel {
  final String id;
  final List<String> participantIds;
  final DateTime createdAt;

  ChatModel({
    required this.id,
    required this.participantIds,
    required this.createdAt,
  });

  /// Genera un ID univoco per la chat privata tra due utenti
  static String generateChatId(String userId1, String userId2) {
    final sortedIds = [userId1, userId2]..sort();
    return '${sortedIds[0]}_${sortedIds[1]}';
  }

  factory ChatModel.fromMap(Map<String, dynamic> map, String id) {
    return ChatModel(
      id: id,
      participantIds: List<String>.from(map['participantIds'] ?? []),
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] ?? 0),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'participantIds': participantIds,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }
}
