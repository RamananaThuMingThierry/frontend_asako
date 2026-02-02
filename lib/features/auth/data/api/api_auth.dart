import 'package:asako/core/constants/api_endpoints.dart';
import 'package:asako/core/network/dio_client.dart';
import '../models/user_model.dart';

class AuthApi {
  final DioClient client;

  AuthApi(this.client);

  Future<(String token, UserModel user)> login({
    required String email,
    required String password,
  }) async {
    final res = await client.dio.post(ApiEndpoints.login, data: {
      "email": email,
      "password": password,
    });

    final data = res.data;

    // ✅ attendu: { token: "...", user: {...} }
    final token = data["token"] as String;
    final user = UserModel.fromJson(data["user"]);
    return (token, user);
  }

  Future<(String token, UserModel user)> register({
    required String name,
    required String email,
    required String contact,
    required String password,
  }) async {
    final res = await client.dio.post(ApiEndpoints.register, data: {
      "name": name,
      "email": email,
      "contact": contact,
      "password": password,
    });

    final data = res.data;
    final token = data["token"] as String;
    final user = UserModel.fromJson(data["user"]);
    return (token, user);
  }

  Future<UserModel> me() async {
    final res = await client.dio.get(ApiEndpoints.me);
    final data = res.data;
    // Ajuste si ton API renvoie {data:{...}}
    final userJson = data["data"] ?? data;
    return UserModel.fromJson(userJson);
  }

  Future<void> logout() async {
    try {
      await client.dio.post(ApiEndpoints.logout);
    } catch (_) {
      // ignore
    }
  }

  // Password reset (adapte à tes endpoints Laravel)
  Future<void> forgotPassword(String email) async {
    await client.dio.post(ApiEndpoints.forgotPassword, data: {"email": email});
  }

  Future<void> verifyCode({required String email, required String code}) async {
    await client.dio.post(ApiEndpoints.verifyCode, data: {"email": email, "code": code});
  }

  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    await client.dio.post(ApiEndpoints.resetPassword, data: {
      "email": email,
      "code": code,
      "password": newPassword,
    });
  }
}
