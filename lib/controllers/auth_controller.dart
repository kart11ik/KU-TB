import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';
import 'token_controller.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();
  
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    _authService.authStateChanges.listen((user) {
      if (user != null) {
        _loadUserData(user.uid);
      } else {
        currentUser.value = null;
      }
    });
  }
  
  Future<void> _loadUserData(String uid) async {
    try {
      final userData = await _authService.getUserData(uid);
      currentUser.value = userData;
    } catch (e) {
      Get.snackbar('Error', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
  
  // Refresh user data (useful when role changes)
  Future<void> refreshUserData() async {
    if (_authService.currentUser != null) {
      await _loadUserData(_authService.currentUser!.uid);
    }
  }
  
  Future<void> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      final user = await _authService.signUp(
        name: name,
        email: email,
        phone: phone,
        password: password,
      );
      
      if (user != null) {
        currentUser.value = user;
        
        // New users are always regular users, not admin
        Get.offAllNamed('/dashboard');
        
        Get.snackbar('Success', 'Account created successfully!', backgroundColor: Colors.green, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      final user = await _authService.signIn(
        email: email,
        password: password,
      );
      
      if (user != null) {
        currentUser.value = user;
        
        // Route based on role
        if (user.role == 'admin') {
          Get.offAllNamed('/admin-dashboard');
        } else {
          Get.offAllNamed('/dashboard');
        }
        
        Get.snackbar('Success', 'Welcome back!', backgroundColor: Colors.green, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> signOut() async {
    try {
      await _authService.signOut();
      currentUser.value = null;
      
      // Clear token controller data
      final tokenController = Get.find<TokenController>();
      tokenController.userTokens.clear();
      tokenController.allTokens.clear();
      tokenController.todayActiveTokens.value = 0;
      tokenController.currentToken.value = null;
      
      Get.offAllNamed('/login');
      Get.snackbar('Success', 'Logged out successfully', backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      Get.snackbar('Error', 'Failed to logout', backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
}
