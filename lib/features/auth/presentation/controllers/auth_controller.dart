import 'package:asako/core/storage/secure_storage_service.dart';
import 'package:asako/features/auth/data/api/api_auth.dart';
import 'package:asako/features/auth/data/models/user_model.dart';
import 'package:flutter/material.dart';

class AuthController extends ChangeNotifier {
  final AuthApi api;
  final SecureStorageService storage;

  AuthController({required this.api, required this.storage});

  UserModel? user;
  bool isLoading = false;
  String? error;

  Future<bool> tryRestoreSession() async {
    final token = await storage.getToken();
    if (token == null || token.isEmpty) return false;

    try {
      user = await api.me();
      return true;
    } catch (_) {
      await storage.deleteToken();
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final result = await api.login(email: email, password: password);
      await storage.saveToken(result.$1);
      user = result.$2;
      return true;
    } catch (e) {
      error = "Email ou mot de passe incorrect.";
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(String name, String email, String contact, String password) async {
    isLoading = true;
    error = null;

    notifyListeners();

    try {
      final result = await api.register(name: name, email: email, contact: contact, password: password);
      await storage.saveToken(result.$1);
      user = result.$2;
      return true;
    } catch (e) {
      error = "Impossible de créer le compte. ${e.toString()}";
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await api.logout();
    await storage.deleteToken();
    user = null;
    notifyListeners();
  }
}
