import 'package:dio/dio.dart';

import 'interceptors/app_interceptors.dart';

class DioClient {
  static Dio createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: "https://www.exercisedb.dev",
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    dio.interceptors.add(AppInterceptor());
    return dio;
  }
}
