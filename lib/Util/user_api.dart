import 'package:dio/dio.dart';
import 'package:yellow_dump_client_android/DTO/user_creation_response.dart';
import 'package:yellow_dump_client_android/DTO/user_update_requset.dart';
import '../DTO/user_creation_request.dart';
import 'DioConfig.dart';

class UserAPI {
 final Dio dio = DioConfig.getDioInstance();

  // Firebase Token 발급 후 서버로 전송
  Future<Response> sendVerifyToken(String idToken) async {
    try {
      print('Firebase Token : $idToken');
      Response response = await dio.post(
        'api/user/verifyToken',
        data: idToken,
        options: Options(
          headers: {'Content-Type': 'application/json'}, // Content-Type 설정
        ),
      );

      print('응답 데이터: ${response.data}'); // 응답 데이터 출력
      return response;
    } catch (e) {
      print('에러 발생: $e'); // 에러 로그 출력
      if (e is DioError) {
        // DioError의 세부 사항을 로그로 출력
        print('DioError 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response?.statusCode}');
          print('응답 데이터: ${e.response?.data}');
        }
      }
      rethrow;
    }
  }

  // 사용자 생성 요청
  Future<Response> createUser(UserCreationRequest userCreationRequest) async {
    try {
      print('User Information : ${userCreationRequest}');
      Response response = await dio.post(
        'api/user/userCreate',
        data: userCreationRequest.toJson(), // UserCreationRequest를 JSON으로 변환하여 전송
        options: Options(
          headers: {'Content-Type': 'application/json'}, // Content-Type 설정
        ),
      );

      print('응답 데이터: ${response.data}'); // 응답 데이터 출력
      return response;
    } catch (e) {
      print('에러 발생: $e'); // 에러 로그 출력
      if (e is DioError) {
        // DioError의 세부 사항을 로그로 출력
        print('DioError 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response?.statusCode}');
          print('응답 데이터: ${e.response?.data}');
        }
      }
      rethrow;
    }
  }

  // 사용자 정보 업데이트
  Future<Response> updateUser(String accessToken, UserUpdateRequest userUpdateRequest) async {
    try {
      print('User Update Information : ${accessToken}');
      Response response = await dio.put(
        'api/user/userUpdate',
        data: userUpdateRequest.toJson(), // UserUpdateRequest를 JSON으로 변환하여 전송
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $accessToken',
          }, // Content-Type 설정
        ),
      );

      print('응답 데이터: ${response.data}'); // 응답 데이터 출력
      return response;
    } catch (e) {
      print('에러 발생: $e'); // 에러 로그 출력
      if (e is DioError) {
        // DioError의 세부 사항을 로그로 출력
        print('DioError 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response?.statusCode}');
          print('응답 데이터: ${e.response?.data}');
        }
      }
      rethrow;
    }
  }

  // 사용자 로그아웃
  Future<Response> logoutUser(String accessToken, String refreshToken) async {
    try {
      print('User Logout Information : ${accessToken}');
      Response response = await dio.post(
        'api/user/userLogout',
        data: {'refreshToken': refreshToken},
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $accessToken',
          }, // Content-Type 설정
        ),
      );

      print('응답 데이터: ${response.data}'); // 응답 데이터 출력
      return response;
    } catch (e) {
      print('에러 발생: $e'); // 에러 로그 출력
      if (e is DioError) {
        // DioError의 세부 사항을 로그로 출력
        print('DioError 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response?.statusCode}');
          print('응답 데이터: ${e.response?.data}');
        }
      }
      rethrow;
    }
  }

  // 사용자 삭제
  Future<Response> deleteUser(String accessToken, String refreshToken) async {

    try {
      print('User Delete Information : ${accessToken}');
      Response response = await dio.delete(
        'api/user/userDelete',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $accessToken',
          }, // Content-Type 설정
        ),
      );

      print('응답 데이터: ${response.data}'); // 응답 데이터 출력
      return response;
    } catch (e) {
      print('에러 발생: $e'); // 에러 로그 출력
      if (e is DioError) {
        // DioError의 세부 사항을 로그로 출력
        print('DioError 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response?.statusCode}');
          print('응답 데이터: ${e.response?.data}');
        }
      }
      rethrow;
    }
  }

  // 사용자 정보 조회
  Future<Response> showUser(String accessToken, String refreshToken) async {

    try {
      print('User Show Information');
      Response response = await dio.get(
        'api/user/show',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $accessToken',
          }, // Content-Type 설정
        ),
      );

      print('응답 데이터: ${response.data}'); // 응답 데이터 출력
      return response;
    } catch (e) {
      print('에러 발생: $e'); // 에러 로그 출력
      if (e is DioError) {
        // DioError의 세부 사항을 로그로 출력
        print('DioError 메시지: ${e.message}');
        if (e.response != null) {
          print('응답 코드: ${e.response?.statusCode}');
          print('응답 데이터: ${e.response?.data}');
        }
      }
      rethrow;
    }
  }
}
