import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'otp_page.dart';
import 'input_formatter.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  String formatPhoneNumber(String phoneNumber) {
    // 숫자만 남기기
    String cleaned = phoneNumber.replaceAll(RegExp(r'\D'), '');

    // 전화번호 형식 맞추기
    if (cleaned.length == 11) {
      return cleaned.replaceFirstMapped(
          RegExp(r'^(\d{3})(\d{4})(\d{4})$'), (Match m) => "${m[1]} ${m[2]} ${m[3]}");
    }
    return phoneNumber; // 형식에 맞지 않으면 그대로 반환
  }

  void handleSubmit(BuildContext context) async {
    // 로딩 상태 설정
    setState(() {
      _isLoading = false;
      _errorMessage = null;
    });
    // 폼 검증
    if (_phoneController.text.isEmpty) {
      setState(() {
        _errorMessage = "전화번호를 입력해주세요.";
      });
      _isLoading = false;
      return;
    }
    if (_phoneController.text.length != 13) {
      setState(() {
        _errorMessage = "유효한 전화번호를 입력해주세요.";
      });
      _isLoading = false;
      return;
    }

    // 전화번호 포맷팅
    String phoneNumber = _phoneController.text;
    String formattedPhoneNumber = formatPhoneNumber(phoneNumber);
    print('formattedPhoneNumber: $formattedPhoneNumber');

    String verificationId;

    try {
      // FirebaseAuth를 사용하여 전화번호 인증 시작
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: '+82${phoneNumber.replaceAll(' ', '').substring(1)}',
        verificationCompleted: (PhoneAuthCredential credential) async {
          // 자동으로 인증 완료된 경우 처리
        },
        verificationFailed: (FirebaseAuthException e) {
          setState(() {
            _errorMessage = "OTP 전송에 실패했습니다: ${e.message}";
          });
        },
        codeSent: (String verId, int? resendToken) {
          verificationId = verId;
          // OTP 페이지로 이동
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => OtpPage(
                phoneNumber: formattedPhoneNumber,
                verificationId: verificationId,
              ),
            ),
          );
        },
        codeAutoRetrievalTimeout: (String verId) {
          verificationId = verId;
        },
      );
    } catch (e) {
      print("Error sending OTP: $e");
      setState(() {
        _errorMessage = "OTP 전송에 실패했습니다: $e";
      });
    } finally {
      // 로딩 상태 해제
      setState(() {
        _isLoading = false;
      });
    }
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
              SizedBox(height: screenHeight * 0.08), // 상단 여백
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
                    // 덤프톡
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
                    // 덤프의 새로운 시작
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
                    SizedBox(height: screenHeight * 0.03), // 간격 추가
                    SizedBox(
                      height: 20, // 에러 메시지를 위한 고정 높이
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
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(11),
                        PhoneNumberFormatter(),
                      ],
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(vertical: 15), // 여기서 높이를 조정
                        prefixIcon: const Icon(Icons.call),
                        hintText: "전화번호를 입력해주세요.",
                        hintStyle: const TextStyle(
                          color: Color(0xffc3c3c3),
                          fontWeight: FontWeight.w600,
                          fontFamily: "Roboto",
                          fontStyle: FontStyle.normal,
                          fontSize: 18.0,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      textAlign: TextAlign.left,
                      onChanged: (value) {
                        setState(() {
                          if (value.isEmpty) {
                            _errorMessage = "전화번호를 입력해주세요.";
                          } else if (value.length != 13) {
                            _errorMessage = "유효한 전화번호를 입력해주세요.";
                          } else {
                            _errorMessage = null;
                          }
                        });
                      },
                    ),
                    SizedBox(height: screenHeight * 0.02), // 간격 추가
                    SizedBox(
                      height: 50,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : () => handleSubmit(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xfffff851), // 버튼 색상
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
                    SizedBox(height: screenHeight * 0.05), // 간격 추가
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
