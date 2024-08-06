import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../DTO/user_creation_request.dart';
import '../../Util/user_api.dart';
import '../Layout/home_page.dart';

class NicknamePage extends StatefulWidget {
  final String phoneNumber;
  const NicknamePage({Key? key, required this.phoneNumber}) : super(key: key);

  @override
  State<NicknamePage> createState() => _NicknamePageState();
}

class _NicknamePageState extends State<NicknamePage> {
  final TextEditingController _nicknameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  Future<void> _saveNickname() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    String nickName = _nicknameController.text;

    if (nickName.isEmpty) {
      setState(() {
        _errorMessage = "닉네임을 입력해주세요.";
        _isLoading = false;
      });
      return;
    }

    try {
      UserCreationRequest request = UserCreationRequest(
        phoneNumber: widget.phoneNumber,
        nickName: nickName,
      );
      await Future.delayed(Duration(seconds: 2));
      Response response = await UserAPI().createUser(request);
      var responseData = response.data;

      await secureStorage.write(key: 'user_id', value: responseData['id'].toString());
      await secureStorage.write(key: 'phone_number', value: responseData['phoneNumber']);
      await secureStorage.write(key: 'nick_name', value: responseData['nickName']);
      await secureStorage.write(key: 'access_token', value: responseData['accessToken']);
      await secureStorage.write(key: 'refresh_token', value: responseData['refreshToken']);
      await secureStorage.write(key: 'expires_in', value: responseData['expiresIn']?.toString());
      await secureStorage.write(key: 'discriminator', value: responseData['discriminator']);

      if (responseData['id'] != null && responseData['id'].toString().isNotEmpty) {
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => HomePage()));
      } else {
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => NicknamePage(phoneNumber: widget.phoneNumber)));
      }

    } catch (e) {
      setState(() {
        if (e is DioError) {
          _errorMessage = e.response?.data ?? '닉네임 저장에 실패했습니다. 다시 시도해주세요.';
        } else {
          _errorMessage = '닉네임 저장에 실패했습니다. 다시 시도해주세요.';
        }
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void handleSubmit(BuildContext context) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    if (_nicknameController.text.isEmpty) {
      setState(() {
        _errorMessage = "닉네임을 입력해주세요.";
        _isLoading = false;
      });
      return;
    }

    await _saveNickname();
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SingleChildScrollView(
          child: Container(
            height: screenHeight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: screenHeight * 0.08),
                Expanded(
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: 1.0,
                      child: Image.asset(
                        "assets/images/dumptalk_main.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "덤프톡",
                        style: TextStyle(
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w600,
                          fontFamily: "Roboto",
                          fontStyle: FontStyle.normal,
                          fontSize: 36.0,
                        ),
                        textAlign: TextAlign.left,
                      ),
                      const Text(
                        " 덤프의 새로운 시작",
                        style: TextStyle(
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w600,
                          fontFamily: "Roboto",
                          fontStyle: FontStyle.normal,
                          fontSize: 18.0,
                        ),
                        textAlign: TextAlign.left,
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      if (_errorMessage != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10.0),
                          child: Text(
                            _errorMessage!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w600,
                              fontFamily: "Roboto",
                              fontStyle: FontStyle.normal,
                              fontSize: 13.0,
                            ),
                          ),
                        ),
                      TextField(
                        controller: _nicknameController,
                        maxLength: 9,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(9),
                        ],
                        decoration: InputDecoration(
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Image.asset(
                              'assets/images/vector.png',
                              width: 20,
                              height: 20,
                            ),
                          ),
                          hintText: '홍길동 or 00개발 or 006나5555',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: Color(0x40000000)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: Color(0x40000000)),
                          ),
                          filled: true,
                          fillColor: Colors.grey[100],
                        ),
                        style: TextStyle(color: Colors.black),
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      SizedBox(
                        height: 50,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : () => handleSubmit(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xfffff851),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: _isLoading
                              ? const CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.black,
                            ),
                          )
                              : const Text(
                            "덤프톡 로그인",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontFamily: "Roboto",
                              fontStyle: FontStyle.normal,
                              fontSize: 22.0,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.05),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
