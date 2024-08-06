import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:yellow_dump_client_android/Util/DioConfig.dart';

import '../main.dart';

class TokenInterceptor extends Interceptor {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  Dio dio;

  TokenInterceptor(this.dio);

  @override
  Future onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final accessToken = await secureStorage.read(key: 'access_token');
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
      print('[REQ] [${options.method}] ${options.uri}');
      print('Access Token: $accessToken');
    } else {
      print('[REQ] [${options.method}] ${options.uri} - No access token found');
    }
    return handler.next(options); // super.onRequest가 아닌 handler.next를 사용합니다.
  }

  @override
  Future onResponse(Response response, ResponseInterceptorHandler handler) async {
    print('[RES] [${response.requestOptions.method}] ${response.requestOptions.uri}');
    return handler.next(response); // super.onResponse가 아닌 handler.next를 사용합니다.
  }

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    print('[ERR] [${err.requestOptions.method}] ${err.requestOptions.uri}');

    if (err.response?.statusCode == 401 && err.requestOptions.path != 'api/auth/refresh') {
      print('[INFO] 401 Unauthorized error detected, attempting to refresh token');
      final refreshToken = await secureStorage.read(key: 'refresh_token');
      if (refreshToken == null) {
        print('[ERR] No refresh token found, rejecting request');
        return handler.reject(err);
      }
      try {
        final dioConfig = DioConfig.getDioInstance();
        final res = await dioConfig.post(
          'api/auth/refresh',
          data: {'refreshToken': refreshToken}, // 요청 본문에 리프레시 토큰을 포함
          options: Options(
            headers: {
              'Authorization': 'Bearer $refreshToken',
            },
          ),
        );


        final newAccessToken = res.data['accessToken'];
        await secureStorage.write(key: 'access_token', value: newAccessToken);
        print('[INFO] Access token refreshed successfully');

        final options = err.requestOptions;
        options.headers['Authorization'] = 'Bearer $newAccessToken';

        print('[INFO] Retrying original request with new access token');
        final cloneReq = await dio.request(
          options.path,
          options: Options(
            method: options.method,
            headers: options.headers,
          ),
          data: options.data,
          queryParameters: options.queryParameters,
        );
        return handler.resolve(cloneReq);

      } on DioException catch (e) {
        print('[ERROR] Token refresh failed: $e');
        await secureStorage.deleteAll();
        Navigator.pushNamedAndRemoveUntil(
          navigatorKey.currentState!.context,
          '/login',
              (Route<dynamic> route) => false,
        );
        return handler.reject(e);
      }
    }

    return handler.reject(err);
  }
}