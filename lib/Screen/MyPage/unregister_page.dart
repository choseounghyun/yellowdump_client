//회원탈퇴 페이지
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../Util/user_api.dart';
import '../../Util/information_api.dart';
import '../Login/login_page.dart';

class UnregisterPage extends StatelessWidget {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage(); // FlutterSecureStorage 인스턴스 생성

  String? accessToken;
  String? refreshToken;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('회원탈퇴'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '정말 회원탈퇴를 하시겠습니까?',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('취소'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () async {
                    accessToken = await secureStorage.read(key: 'access_token');
                    refreshToken = await secureStorage.read(key: 'refresh_Token');
                    print('$accessToken');
                    Response response = await UserAPI().deleteUser(accessToken!,refreshToken!);
                    if (response.statusCode == 200) {
                      final user = FirebaseAuth.instance.currentUser;
                      if (user != null) {
                        await user.delete();
                      }
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    }
                  },
                  child: Text('회원탈퇴'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}