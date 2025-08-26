import 'package:dio/dio.dart';

class AppInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final uri = options.uri.toString();
    if(uri.startsWith("http://")){
      final newUri = uri.replaceFirst("http://", "https://");
      options.path=newUri;
      options.baseUrl="";
      options.path=newUri;
    }

    // Add headers (e.g., auth token)
    options.headers['Authorization'] = "Bearer YOUR_TOKEN";
    options.headers['Accept'] = "application/json";

    print("[DIO-REQUEST] ${options.method} => ${options.uri}");
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print("[DIO-RESPONSE] ${response.statusCode} => ${response.data}");
    return handler.next(response);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    print("[DIO-ERROR] ${err.response?.statusCode} => ${err.message}");
    return handler.next(err);
  }
}
