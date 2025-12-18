class ScanResult {
  final String id;
  final String userId;
  final String type; // 'text' or 'barcode'
  final String content;
  final DateTime timestamp;
  final String? imagePath;

  ScanResult({
    required this.id,
    required this.userId,
    required this.type,
    required this.content,
    required this.timestamp,
    this.imagePath,
  });

  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'type': type,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'imagePath': imagePath,
    };
  }

  // Create from Firestore document
  factory ScanResult.fromMap(Map<String, dynamic> map) {
    return ScanResult(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      type: map['type'] ?? '',
      content: map['content'] ?? '',
      timestamp: DateTime.parse(map['timestamp']),
      imagePath: map['imagePath'],
    );
  }
}