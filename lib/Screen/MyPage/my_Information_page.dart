import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:yellow_dump_client_android/Util/user_api.dart';
import '../Login/login_page.dart';
import 'nickname_modify_page.dart';
import 'unregister_page.dart'; // unregister_page.dart 파일 임포트

class MyInformationPage extends StatefulWidget {
  @override
  _MyInformationPageState createState() => _MyInformationPageState();
}

class _MyInformationPageState extends State<MyInformationPage> {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  String? userId;
  String? phoneNumber;
  String? nickName;
  String? accessToken;
  String? refreshToken;
  String? expiresIn;

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  Future<void> _loadUserInfo() async {
    userId = await secureStorage.read(key: 'user_id');
    phoneNumber = await secureStorage.read(key: 'phone_number');
    nickName = await secureStorage.read(key: 'nick_name');
    accessToken = await secureStorage.read(key: 'access_token');
    refreshToken = await secureStorage.read(key: 'refresh_token');
    expiresIn = await secureStorage.read(key: 'expires_in');

    setState(() {});
  }

  Future<void> _updateNickName(String newNickName) async {
    nickName = newNickName;
    await secureStorage.write(key: 'nick_name', value: newNickName);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('내 정보'),
        backgroundColor: Colors.blueAccent,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/images/profile.jpg'),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Text(
                nickName ?? '닉네임 없음',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            Center(
              child: Text(
                phoneNumber ?? '전화번호 없음',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
            SizedBox(height: 30),
            Divider(),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('닉네임 수정'),
              onTap: () async {
                final newNickname = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => nicknameModifyPage(currentNickname: nickName!, accessToken: accessToken!)),
                );

                if (newNickname != null) {
                  _updateNickName(newNickname);
                }
              },
            ),
            /* ListTile(
              leading: Icon(Icons.notifications),
              title: Text('알림 설정'),
              onTap: () {
                // 알림 설정 페이지로 이동
              },
            ), */
            ListTile(
              leading: Icon(Icons.lock),
              title: Text('비밀번호 변경'),
              onTap: () {
                // 비밀번호 변경 페이지로 이동
              },
            ),
            ListTile(
              leading: Icon(Icons.help),
              title: Text('고객센터'),
              onTap: () {
                // 고객센터 페이지로 이동
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('로그아웃'),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text('로그아웃'),
                      content: Text('정말 로그아웃 하시겠습니까?'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('취소'),
                        ),
                        TextButton(
                          onPressed: () async {
                            Response response = await UserAPI().logoutUser(accessToken!, refreshToken!);
                            if (response.statusCode == 200) {
                              await FirebaseAuth.instance.signOut();
                              await secureStorage.deleteAll(); // 로그아웃 시 저장된 데이터 삭제
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => LoginPage()),
                              );
                            }
                          },
                          child: Text('로그아웃'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.person_remove),
              title: Text('회원탈퇴'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UnregisterPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
