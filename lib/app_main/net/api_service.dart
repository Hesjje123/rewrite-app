import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../configs/env.dart';

/// 统一请求层（对应原包 net/api_service.dart）。
/// 注意：响应按原包约定 AES/RC4 解密，重建时保持同一加密层。
class ApiService extends GetxService {
  late final Dio dio;
  final Env env = Get.find<Env>();

  @override
  void onInit() {
    dio = Dio(BaseOptions(
      baseUrl: env.apiHost,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    ));
    dio.interceptors.add(LogInterceptor(requestBody: false));
  }
}

class ApiException implements Exception {
  final int code;
  final String message;
  ApiException(this.code, this.message);

  @override
  String toString() => 'ApiException($code): $message';
}

/// 简单响应包装（按原包 response_util 约定）
class ApiResponse<T> {
  final int code; // 0 或 200 表示成功
  final String message;
  final T? data;
  ApiResponse({required this.code, required this.message, this.data});

  bool get isSuccess => code == 0 || code == 200;
}
