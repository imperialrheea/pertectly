import 'package:cloud_firestore/cloud_firestore.dart';

class AuditLog {
  final String id;
  final String concernId;
  final String actorId;
  final String action;
  final DateTime timestamp;
  final String details;

  AuditLog({
    required this.id,
    required this.concernId,
    required this.actorId,
    required this.action,
    required this.timestamp,
    required this.details,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'concernId': concernId,
      'actorId': actorId,
      'action': action,
      'timestamp': Timestamp.fromDate(timestamp),
      'details': details,
    };
  }

  factory AuditLog.fromMap(Map<String, dynamic> map, String id) {
    return AuditLog(
      id: id,
      concernId: map['concernId'] ?? '',
      actorId: map['actorId'] ?? '',
      action: map['action'] ?? '',
      timestamp: (map['timestamp'] as Timestamp).toDate(),
      details: map['details'] ?? '',
    );
  }
}
