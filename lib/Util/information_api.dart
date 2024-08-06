import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../DTO/information_request.dart';
import '../DTO/information_response.dart';
import '../DTO/information_update_request.dart';
import 'DioConfig.dart';

class InformationAPI {
  final Dio dio = DioConfig.getDioInstance();

  Future<Response> createBoard(String accessToken, String refreshToken, InformationRequest informationRequest, XFile? imageFile) async {
    try {
      print('보낼 데이터: ${informationRequest.toJson()}');

      FormData formData = FormData();
      formData.fields.addAll([
        MapEntry('data', jsonEncode(informationRequest.toJson())),
      ]);

      if (imageFile != null) {
        formData.files.add(MapEntry(
          'images',
          await MultipartFile.fromFile(
            imageFile.path,
            filename: imageFile.name,
          ),
        ));
      } else {
        formData.files.add(MapEntry(
          'images',
          MultipartFile.fromString('', filename: ''),
        ));
      }

      Response response = await dio.post(
        'api/information/create',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        ),
      );

      print('응답 데이터: ${response.data}');
      return response;
    } catch (e) {
      print('에러 발생: $e');
      if (e is DioException) {
        print('DioException 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response!.statusCode}');
          print('응답 데이터: ${e.response!.data}');
        }
      }
      rethrow;
    }
  }

  Future<List<InformationResponse>> list(int page, int size) async {
    try {
      Response response = await dio.get(
        'api/information/list',
        queryParameters: {'page': page, 'size': size},
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      print('응답 데이터: ${response.data}');

      List<InformationResponse> posts = (response.data as List)
          .map((json) => InformationResponse.fromJson(json))
          .toList();
      return posts;
    } catch (e) {
      print('에러 발생: $e');
      if (e is DioException) {
        print('DioException 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response?.statusCode}');
          print('응답 데이터: ${e.response?.data}');
        }
      }
      rethrow;
    }
  }

  Future<List<InformationResponse>> filter(int page, int size, {String? informationType, String? title, String? content, String? regionOld, String? regionNew, String? category, String? detail}) async {
    try {
      Map<String, dynamic> queryParams = {
        'page': page,
        'size': size,
      };

      if (informationType != null) queryParams['informationType'] = informationType;
      if (title != null) queryParams['title'] = title;
      if (content != null) queryParams['content'] = content;
      if (regionOld != null) queryParams['regionOld'] = regionOld;
      if (regionNew != null) queryParams['regionNew'] = regionNew;
      if (category != null) queryParams['category'] = category;
      if (detail != null) queryParams['detail'] = detail;

      Response response = await dio.get(
        'api/information/filter',
        queryParameters: queryParams,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      print('응답 데이터: ${response.data}');

      List<InformationResponse> posts = (response.data as List)
          .map((json) => InformationResponse.fromJson(json))
          .toList();
      return posts;
    } catch (e) {
      print('에러 발생: $e');
      if (e is DioException) {
        print('DioException 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response?.statusCode}');
          print('응답 데이터: ${e.response?.data}');
        }
      }
      rethrow;
    }
  }

  Future<Response> deletedBoard(String accessToken, String refreshToken, int informationId) async {
    try {
      print('보낼 데이터: $informationId');
      Response response = await dio.delete(
        'api/information/delete/$informationId',
        data: {'refreshToken': refreshToken},
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $accessToken',
          },
        ),
      );
      print('응답 데이터: ${response.data}');
      return response;
    } catch (e) {
      print('에러 발생: $e');
      if (e is DioException) {
        print('DioException 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response?.statusCode}');
          print('응답 데이터: ${e.response?.data}');
        }
      }
      rethrow;
    }
  }

  Future<Response> show(String accessToken, String refreshToken, int informationId) async {
    try {
      print('보낼 데이터: $informationId');
      Response response = await dio.get(
        'api/information/show/$informationId',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $accessToken',
          },
        ),
      );
      print('응답 데이터: ${response.data}');
      return response;
    } catch (e) {
      print('에러 발생: $e');
      if (e is DioException) {
        print('DioException 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response?.statusCode}');
          print('응답 데이터: ${e.response?.data}');
        }
      }
      rethrow;
    }
  }

  Future<Response> updateBoard(String accessToken, String refreshToken, InformationUpdateRequest informationUpdateRequest, XFile? imageFile, int informationId) async {
    try {
      print('보낼 데이터: ${informationUpdateRequest.toJson()}');

      FormData formData = FormData();
      formData.fields.addAll([
        MapEntry('data', jsonEncode(informationUpdateRequest.toJson())),
      ]);

      if (imageFile != null) {
        formData.files.add(MapEntry(
          'images',
          await MultipartFile.fromFile(
            imageFile.path,
            filename: imageFile.name,
          ),
        ));
      } else {
        formData.files.add(MapEntry(
          'images',
          MultipartFile.fromString('', filename: ''),
        ));
      }

      Response response = await dio.put(
        'api/information/update/$informationId',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        ),
      );

      print('응답 데이터: ${response.data}');
      return response;
    } catch (e) {
      print('에러 발생: $e');
      if (e is DioException) {
        print('DioException 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response!.statusCode}');
          print('응답 데이터: ${e.response!.data}');
        }
      }
      rethrow;
    }
  }
}
