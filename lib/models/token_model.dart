import 'package:cloud_firestore/cloud_firestore.dart';

class TokenModel {
  final String tokenId;
  final String tokenNumber;
  final String userId;
  final String name;
  final String email;
  final String phone;
  final String purpose;
  final String status; // 'pending', 'completed', 'skipped'
  final int queuePosition;
  final String estimatedTime;
  final DateTime createdAt;

  TokenModel({
    required this.tokenId,
    required this.tokenNumber,
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.purpose,
    this.status = 'pending',
    required this.queuePosition,
    required this.estimatedTime,
    required this.createdAt,
  });

  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'tokenId': tokenId,
      'tokenNumber': tokenNumber,
      'userId': userId,
      'name': name,
      'email': email,
      'phone': phone,
      'purpose': purpose,
      'status': status,
      'queuePosition': queuePosition,
      'estimatedTime': estimatedTime,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Create from Firestore document
  factory TokenModel.fromMap(Map<String, dynamic> map) {
    return TokenModel(
      tokenId: map['tokenId'] ?? '',
      tokenNumber: map['tokenNumber'] ?? '',
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      purpose: map['purpose'] ?? '',
      status: map['status'] ?? 'pending',
      queuePosition: map['queuePosition'] ?? 0,
      estimatedTime: map['estimatedTime'] ?? '',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  // Copy with method
  TokenModel copyWith({
    String? tokenId,
    String? tokenNumber,
    String? userId,
    String? name,
    String? email,
    String? phone,
    String? purpose,
    String? status,
    int? queuePosition,
    String? estimatedTime,
    DateTime? createdAt,
  }) {
    return TokenModel(
      tokenId: tokenId ?? this.tokenId,
      tokenNumber: tokenNumber ?? this.tokenNumber,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      purpose: purpose ?? this.purpose,
      status: status ?? this.status,
      queuePosition: queuePosition ?? this.queuePosition,
      estimatedTime: estimatedTime ?? this.estimatedTime,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
