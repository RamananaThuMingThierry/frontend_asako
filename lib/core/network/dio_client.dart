import 'package:asako/core/constants/api_endpoints.dart';
import 'package:asako/core/storage/secure_storage_service.dart';
import 'package:dio/dio.dart';


class DioClient {
  final Dio dio;
  final SecureStorageService storage;

  DioClient({required this.storage})
      : dio = Dio(BaseOptions(
          baseUrl: ApiEndpoints.baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          headers: {
            "Accept": "application/json",
            "Content-Type": "application/json",
          },
        )) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await storage.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          handler.next(options);
        },
        onError: (e, handler) async {

          if (e.response?.statusCode == 401) {
            await storage.deleteToken();
          }

          handler.next(e);
        },
      ),
    );
  }
}
