import 'package:dio/dio.dart';

class DioClient {
  static Dio get dio {
    final dio = Dio(
      BaseOptions(
        validateStatus: (status) => status! < 500, // 允许 400-499 状态码不触发异常
      ),
    );

    // 设置请求超时
    dio.options.connectTimeout = const Duration(seconds: 10);
    dio.options.receiveTimeout = const Duration(seconds: 10);

    // 添加拦截器（日志、Token 处理）
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers["Authorization"] = "Bearer your_token";
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          return handler.next(e);
        },
      ),
    );

    // 添加日志拦截器
    dio.interceptors.add(
      LogInterceptor(
        request: true, // 打印请求
        requestHeader: true, // 打印请求头
        requestBody: true, // 打印请求体
        responseHeader: false, // 不打印响应头
        responseBody: true, // 打印响应体
        error: true, // 打印错误信息
      ),
    );

    return dio;
  }
}
