import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import '../models/token_model.dart';

class TokenService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Generate unique token number
  Future<String> _generateTokenNumber() async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);

    // Get count of tokens created today
    final snapshot = await _firestore
        .collection('tokens')
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .get();

    final tokenCount = snapshot.docs.length + 1;
    final tokenNumber = 'TKN${tokenCount.toString().padLeft(3, '0')}';
    
    return tokenNumber;
  }

  // Calculate estimated waiting time
  String _calculateEstimatedTime(int queuePosition) {
    // Assuming 10 minutes per token
    final minutes = queuePosition * 10;
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;

    if (hours > 0) {
      return '$hours hr ${remainingMinutes} min';
    }
    return '$remainingMinutes min';
  }

  // Get queue position
  Future<int> _getQueuePosition() async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);

    final snapshot = await _firestore
        .collection('tokens')
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('status', isEqualTo: 'pending')
        .get();

    return snapshot.docs.length + 1;
  }

  // Check if user has active token today
  Future<bool> hasActiveToken(String userId) async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);

    final snapshot = await _firestore
        .collection('tokens')
        .where('userId', isEqualTo: userId)
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('status', isEqualTo: 'pending')
        .get();

    return snapshot.docs.isNotEmpty;
  }

  // Book a token
  Future<TokenModel> bookToken({
    required String userId,
    required String name,
    required String email,
    required String phone,
    required String purpose,
  }) async {
    try {
      // Check if user already has an active token
      if (await hasActiveToken(userId)) {
        throw 'You already have an active token for today';
      }

      // Generate token details
      final tokenNumber = await _generateTokenNumber();
      final queuePosition = await _getQueuePosition();
      final estimatedTime = _calculateEstimatedTime(queuePosition);

      // Create token model
      final token = TokenModel(
        tokenId: _firestore.collection('tokens').doc().id,
        tokenNumber: tokenNumber,
        userId: userId,
        name: name,
        email: email,
        phone: phone,
        purpose: purpose,
        status: 'pending',
        queuePosition: queuePosition,
        estimatedTime: estimatedTime,
        createdAt: DateTime.now(),
      );

      // Save to Firestore
      await _firestore.collection('tokens').doc(token.tokenId).set(token.toMap());

      return token;
    } catch (e) {
      throw 'Failed to book token: $e';
    }
  }

  // Get user's tokens
  Stream<List<TokenModel>> getUserTokens(String userId) {
    return _firestore
        .collection('tokens')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TokenModel.fromMap(doc.data()))
            .toList());
  }

  // Get today's active tokens count
  Future<int> getTodayActiveTokensCount() async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);

    final snapshot = await _firestore
        .collection('tokens')
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('status', isEqualTo: 'pending')
        .get();

    return snapshot.docs.length;
  }

  // Get all tokens (Admin)
  Stream<List<TokenModel>> getAllTokens() {
    return _firestore
        .collection('tokens')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TokenModel.fromMap(doc.data()))
            .toList());
  }

  // Update token status (Admin)
  Future<void> updateTokenStatus(String tokenId, String status) async {
    try {
      await _firestore.collection('tokens').doc(tokenId).update({
        'status': status,
      });
    } catch (e) {
      throw 'Failed to update token status';
    }
  }

  // Get token by ID
  Future<TokenModel?> getTokenById(String tokenId) async {
    try {
      final doc = await _firestore.collection('tokens').doc(tokenId).get();
      if (doc.exists) {
        return TokenModel.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      throw 'Failed to get token';
    }
  }

  // Get today's tokens (Admin)
  Stream<List<TokenModel>> getTodayTokens() {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);

    return _firestore
        .collection('tokens')
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TokenModel.fromMap(doc.data()))
            .toList());
  }
}
