import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../services/token_service.dart';
import '../models/token_model.dart';

class TokenController extends GetxController {
  final TokenService _tokenService = TokenService();
  
  final RxList<TokenModel> userTokens = <TokenModel>[].obs;
  final RxList<TokenModel> allTokens = <TokenModel>[].obs;
  final RxInt todayActiveTokens = 0.obs;
  final RxBool isLoading = false.obs;
  final Rx<TokenModel?> currentToken = Rx<TokenModel?>(null);
  
  // Book a token
  Future<void> bookToken({
    required String userId,
    required String name,
    required String email,
    required String phone,
    required String purpose,
  }) async {
    try {
      isLoading.value = true;
      
      final token = await _tokenService.bookToken(
        userId: userId,
        name: name,
        email: email,
        phone: phone,
        purpose: purpose,
      );
      
      currentToken.value = token;
      Get.toNamed('/success');
      
    } catch (e) {
      Get.snackbar('Error', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
  
  // Load user tokens
  void loadUserTokens(String userId) {
    // Clear existing tokens first
    userTokens.clear();
    
    _tokenService.getUserTokens(userId).listen((tokens) {
      userTokens.value = tokens;
    });
  }
  
  // Load today's active tokens count
  Future<void> loadTodayActiveTokens() async {
    try {
      final count = await _tokenService.getTodayActiveTokensCount();
      todayActiveTokens.value = count;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load tokens count', backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
  
  // Check if user has active token
  Future<bool> hasActiveToken(String userId) async {
    try {
      return await _tokenService.hasActiveToken(userId);
    } catch (e) {
      return false;
    }
  }
  
  // Load all tokens (Admin)
  void loadAllTokens() {
    _tokenService.getAllTokens().listen((tokens) {
      allTokens.value = tokens;
    });
  }
  
  // Load today's tokens (Admin)
  void loadTodayTokens() {
    _tokenService.getTodayTokens().listen((tokens) {
      allTokens.value = tokens;
    });
  }
  
  // Update token status (Admin)
  Future<void> updateTokenStatus(String tokenId, String status) async {
    try {
      await _tokenService.updateTokenStatus(tokenId, status);
      Get.snackbar('Success', 'Token status updated', backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      Get.snackbar('Error', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
}
