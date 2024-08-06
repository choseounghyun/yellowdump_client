import 'package:dio/dio.dart';
import 'package:yellow_dump_client_android/Util/token_interceptor.dart';

class DioConfig {
  static Dio getDioInstance() {
    Dio dio = Dio();
    dio.options.baseUrl = 'http://10.0.2.2:8080/';
    dio.options.connectTimeout = Duration(seconds: 10); // 5000 밀리초는 5초입니다.
    dio.options.receiveTimeout = Duration(seconds: 10); // 3000 밀리초는 3초입니다.

    //token interceptor
    dio.interceptors.add(TokenInterceptor(dio));

    // 요청 및 응답 로깅 인터셉터 추가
    dio.interceptors.add(LogInterceptor(
      request: true,
      requestBody: true,
      requestHeader: true,
      responseHeader: true,
      responseBody: true,
      error: true,
    ));

    return dio;
  }
}
