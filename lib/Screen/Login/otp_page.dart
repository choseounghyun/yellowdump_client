import 'package:flutter/material.dart';
import 'package:telephony/telephony.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:yellow_dump_client_android/Screen/Layout/home_page.dart';
import '../../Util/user_api.dart';
import 'nickname_page.dart';

class OtpPage extends StatefulWidget {
  final String phoneNumber;
  final String verificationId;

  const OtpPage(
      {Key? key, required this.phoneNumber, required this.verificationId})
      : super(key: key);

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final Telephony telephony = Telephony.instance;
  final TextEditingController _otpController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    listenForOtp();
  }

  void listenForOtp() {
    telephony.listenIncomingSms(
      onNewMessage: (SmsMessage message) {
        if (message.body != null &&
            (message.body!.contains('Firebase') ||
                message.body!.contains('인증 코드'))) {
          String? otpCode = _extractOtpCode(message.body!);
          if (otpCode != null) {
            setState(() {
              _otpController.text = otpCode;
            });
            handleSubmit(context);
          }
        }
      },
      listenInBackground: false,
    );
  }

  String? _extractOtpCode(String smsBody) {
    RegExp regExp = RegExp(r'\b\d{6}\b');
    RegExpMatch? match = regExp.firstMatch(smsBody);
    return match?.group(0);
  }

  Future<void> handleSubmit(BuildContext context) async {
    setState(() {
      _isLoading = false;
      _errorMessage = null;
    });

    if (_otpController.text.isEmpty) {
      setState(() {
        _errorMessage = "인증 번호를 입력해주세요.";
        _isLoading = false;
      });
      return;
    }
    if (_otpController.text.length != 6) {
      setState(() {
        _errorMessage = "유효한 인증 번호를 입력해주세요.";
        _isLoading = false;
      });
      return;
    }

    if (_formKey.currentState!.validate() && !_isLoading) {
      setState(() {
        _isLoading = true;
      });

      try {
        String smsCode = _otpController.text.trim();
        print('OTP Code: $smsCode');

        PhoneAuthCredential credential = PhoneAuthProvider.credential(
          verificationId: widget.verificationId,
          smsCode: smsCode,
        );
        print('PhoneAuthCredential created');

        UserCredential userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);
        print('User signed in');

        String? idToken = await userCredential.user?.getIdToken();
        print('Firebase 토큰: $idToken');
        print('phoneNumber: ${widget.phoneNumber}');

        if (idToken != null) {
          await secureStorage.write(
              key: 'firebase_token', value: idToken);
          String? storedToken =
          await secureStorage.read(key: 'firebase_token');

          if (storedToken != null) {
            Response response = await UserAPI()
                .sendVerifyToken(storedToken);
            if (response.statusCode == 200) {
              print('응답 데이터: ${response.data}');
              var responseData = response.data;

              await secureStorage.write(
                  key: 'user_id', value: responseData['id'].toString());
              await secureStorage.write(
                  key: 'phone_number', value: responseData['phoneNumber']);
              await secureStorage.write(
                  key: 'nick_name', value: responseData['nickName']);
              await secureStorage.write(
                  key: 'access_token', value: responseData['accessToken']);
              await secureStorage.write(
                  key: 'refresh_token', value: responseData['refreshToken']);
              await secureStorage.write(
                  key: 'expires_in',
                  value: responseData['expiresIn']?.toString());
              await secureStorage.write(
                  key: 'discriminator',
                  value: responseData['discriminator']?.toString());

              if (responseData['id'] != null &&
                  responseData['id'].toString().isNotEmpty) {
                Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => HomePage()));
              } else {
                Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) =>
                        NicknamePage(phoneNumber: widget.phoneNumber)));
              }
            } else {
              showErrorSnackBar(context, "서버 요청 실패: ${response.statusCode}");
            }
          } else {
            showErrorSnackBar(context, "저장된 토큰을 찾을 수 없습니다.");
          }
        } else {
          showErrorSnackBar(context, "토큰 발급에 실패했습니다.");
        }
      } catch (e) {
        showErrorSnackBar(context, "인증에 실패했습니다: $e");
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.red,
        action: SnackBarAction(
          label: '재시도',
          onPressed: () {
            handleSubmit(context);
          },
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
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
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("덤프톡",
                        style: TextStyle(
                            color: Color(0xff000000),
                            fontWeight: FontWeight.w600,
                            fontFamily: "Roboto",
                            fontStyle: FontStyle.normal,
                            fontSize: 36.0),
                        textAlign: TextAlign.left),
                    const Text(" 덤프의 새로운 시작",
                        style: TextStyle(
                            color: Color(0xff000000),
                            fontWeight: FontWeight.w600,
                            fontFamily: "Roboto",
                            fontStyle: FontStyle.normal,
                            fontSize: 18.0),
                        textAlign: TextAlign.left),
                    SizedBox(height: screenHeight * 0.04),
                    SizedBox(
                      height: 20,
                      child: _errorMessage != null
                          ? Text(
                        _errorMessage!,
                        style: const TextStyle(
                          color: Color(0xffff0000),
                          fontWeight: FontWeight.w600,
                          fontFamily: "Roboto",
                          fontStyle: FontStyle.normal,
                          fontSize: 13.0,
                        ),
                      )
                          : null,
                    ),
                    Form(
                      key: _formKey,
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        controller: _otpController,
                        decoration: InputDecoration(
                          hintText: "인증번호 6자리를 입력해주세요.",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    SizedBox(
                      height: 50,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed:
                        _isLoading ? null : () => handleSubmit(context),
                        style: ButtonStyle(
                          backgroundColor:
                          MaterialStateProperty.all(const Color(0xfffff851)),
                          shape: MaterialStateProperty.all<
                              RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator()
                            : const Text(
                          "확인",
                          style: TextStyle(
                              color: Color(0xff000000),
                              fontWeight: FontWeight.w600,
                              fontFamily: "Roboto",
                              fontStyle: FontStyle.normal,
                              fontSize: 22.0),
                          textAlign: TextAlign.left,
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
    );
  }
}
