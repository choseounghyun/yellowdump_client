import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:yellow_dump_client_android/Util/user_api.dart';

import '../../DTO/user_update_requset.dart'; // UserUpdateRequest 클래스가 정의된 파일 경로를 추가

class nicknameModifyPage extends StatefulWidget {
  final String currentNickname;
  final String accessToken;
  nicknameModifyPage({required this.currentNickname, required this.accessToken});

  @override
  _nicknameModifyPageState createState() => _nicknameModifyPageState();
}

class _nicknameModifyPageState extends State<nicknameModifyPage> {
  final TextEditingController _nicknameController = TextEditingController();
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  UserAPI userAPI = UserAPI();

  @override
  void initState() {
    super.initState();
    _nicknameController.text = widget.currentNickname;
  }

  Future<void> _saveNickname() async {
    String newNickname = _nicknameController.text;

    if (newNickname.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('닉네임을 입력하세요.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    UserUpdateRequest request = UserUpdateRequest(nickName: newNickname);
    try {
      Response response = await userAPI.updateUser(widget.accessToken, request);

      if (response.statusCode == 200) {
        await secureStorage.write(key: 'nick_name', value: newNickname);
        Navigator.pop(context, newNickname); // Save and return the new nickname
      } else {
        // Handle error response
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('닉네임을 업데이트하는 중에 오류가 발생했습니다. 다시 시도해주세요.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('서버와 통신 중에 오류가 발생했습니다. 인터넷 연결을 확인해주세요.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('닉네임 수정'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nicknameController,
              decoration: InputDecoration(labelText: '새 닉네임'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveNickname,
              child: Text('저장'),
            ),
          ],
        ),
      ),
    );
  }
}
