import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:remedi_kopo/remedi_kopo.dart';
import '../../../DTO/information_request.dart';
import '../../Layout/button/items_round_label.dart';
import '../information_items.dart';
import '../../../Util/information_api.dart';

class InformationUnloadCreate extends StatefulWidget {
  const InformationUnloadCreate({super.key});

  @override
  _InformationUnloadCreate createState() => _InformationUnloadCreate();
}

class _InformationUnloadCreate extends State<InformationUnloadCreate> {
  InformationRequest? responseData;
  final FlutterSecureStorage secureStorage =
  const FlutterSecureStorage(); // FlutterSecureStorage 인스턴스 생성
  InformationAPI informationAPI = InformationAPI();
  TextEditingController _AddressController = TextEditingController();

  String? accessToken;
  String? refreshToken;

  // 상태 변수
  bool informationType = false;
  String title = '';
  String content = '';

  // 지역
  String regionNew = '';
  String regionOld = '';
  String regionDetail = '';

  // 가격 정보
  String price = '0';
  int pricetext = 0;
  String paymentDetail = '';
  String selectedType = ''; // 협의, 무대, 보조, 사토비 중 하나를 선택하기 위한 변수
  String additionalType = ''; // 추가 협의 버튼
  String displayPrice = '';
  bool isNegotiate = false;
  TextEditingController _priceController = TextEditingController();

  // 날짜 정보
  String scheduleInfo = '';

  // 연락처 정보
  String contactPhone = '';
  final TextEditingController _storedPhoneController = TextEditingController();
  final TextEditingController _userPhoneController = TextEditingController();
  bool isStoredPhoneActive = true;
  String userEnteredPhone = '';

  // 품목 정보
  String? category;
  String? detail;
  String? tone ;
  String? quantity ;

  XFile? imageFile;

  @override
  void initState() {
    super.initState();
    _loadPhoneNumber();
    _priceController.text = price;
  }

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }
  //전화번호
  void _togglePhoneInput() {
    setState(() {
      isStoredPhoneActive = !isStoredPhoneActive;
    });
  }

  Future<void> _loadPhoneNumber() async {
    String? storedPhoneNumber = await secureStorage.read(key: 'phone_number');
    if (storedPhoneNumber != null) {
      setState(() {
        _storedPhoneController.text = storedPhoneNumber;
      });
    }
  }

  //위치
  Widget AddressText() {
    return GestureDetector(
      onTap: () async {
        HapticFeedback.mediumImpact();
        // 카카오 주소 API 호출 및 결과를 받아옴
        KopoModel model = await Navigator.push(
          context,
          CupertinoPageRoute(
            builder: (context) => RemediKopo(),
          ),
        );
        // 선택한 주소 정보를 출력
        if (model != null) {
          setState(() {
            _AddressController.text =
            '${model.address!} ${model.buildingName!}';
            regionNew = '${model.address!} ${model.buildingName!}';
            regionOld = '${model.sido!} ${model.sigungu!} ${model.bname!}';
            print('선택한 주소 정보1: $regionNew');
            print('선택한 주소 정보2: $regionOld');
          });
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '주소',
            style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          TextFormField(
            enabled: false,
            decoration: InputDecoration(
              contentPadding:
              const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.0),
                borderSide: BorderSide(color: Colors.black),
              ),
              hintText: '주소를 입력해주세요.',
              hintStyle: TextStyle(color: Colors.grey),
            ),
            controller: _AddressController,
            style: TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }

  // 갤러리에서 이미지를 선택하는 함수
  Future<void> _pickImage() async {
    try {
      final pickedFile =
      await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          imageFile = XFile(pickedFile.path); // 선택된 이미지 파일을 XFile 객체로 저장
        });
      }
    } catch (e) {
      print('이미지 선택 에러: $e');
    }
  }

  // 입력 필드를 렌더링하는 함수
  Widget buildTextField(String label, String hint,
      {bool isMultiline = false, Function(String)? onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 5.0),
          child: Text(
            label,
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
        ),
        TextField(
          onChanged: onChanged,
          maxLines: isMultiline ? 10 : 1,
          decoration: InputDecoration(
            contentPadding:
            const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5.0),
              borderSide: BorderSide(color: Colors.black),
            ),
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  void _updateTypes(String type) {
    setState(() {
      if (type == '협의') {
        if (selectedType == '협의') {
          selectedType = '';
          additionalType = '';
        } else if (selectedType.isEmpty) {
          selectedType = '협의';
        } else if (selectedType == '보조' || selectedType == '사토비') {
          additionalType = additionalType == '협의' ? '' : '협의';
        }
      } else if (type == '보조') {
        if (selectedType == '보조') {
          selectedType = '';
          additionalType = '';
        } else if (selectedType == '협의') {
          additionalType = additionalType == '보조' ? '' : '보조';
        } else {
          selectedType = '보조';
          additionalType = '';
        }
      } else if (type == '무대') {
        if (selectedType == '무대') {
          selectedType = '';
          additionalType = '';
        } else {
          selectedType = '무대';
          additionalType = '';
        }
      } else if (type == '사토비') {
        if (selectedType == '사토비') {
          selectedType = '';
          additionalType = '';
        } else if (selectedType == '협의') {
          additionalType = additionalType == '사토비' ? '' : '사토비';
        } else {
          selectedType = '사토비';
          additionalType = '';
        }
      }

      // 가격 필드가 사라질 때 가격 정보 업데이트
      if (selectedType == '협의' || selectedType == '무대') {
        price = '';
        _priceController.clear();
      }

      _updateDisplayPrice();
    });
  }

  void _updateDisplayPrice() {
    if (selectedType == '협의' || selectedType == '무대') {
      displayPrice = selectedType;
      price = ''; // 협의 또는 무대일 때는 가격을 비워줍니다.
    } else if (selectedType == '보조' || selectedType == '사토비') {
      if (additionalType == '협의') {
        displayPrice = '$selectedType 협의';
        price = ''; // 협의 또는 무대일 때는 가격을 비워줍니다.
      } else if (price.isNotEmpty) {
        displayPrice = '$selectedType $price원';
      } else {
        displayPrice = selectedType;
      }
    } else {
      displayPrice = '';
      price = ''; // 협의 또는 무대일 때는 가격을 비워줍니다.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('하차지(반입) 글쓰기'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: _pickImage,
              style: ElevatedButton.styleFrom(
                padding:
                const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              ),
              child: const Text('사진 선택'),
            ),
            const SizedBox(height: 10),
            buildTextField('제목', '제목을 입력해주세요',
                onChanged: (value) => title = value),
            const SizedBox(height: 10),
            buildTextField('내용',
                '상차지 관련 내용을 입력해주세요.\n적재물, 현장 특이사항을 입력해주세요.\nex) 돌들이 많아요.\n빠께스 있어요.\n폐기물 조각들이 조금 섞여 있어요.\n한수가 조금 있어요.\n오전에만 반출 가능 합니다.\n크레인 상차라 1시간 걸립니다.',
                isMultiline: true, onChanged: (value) => content = value),
            const SizedBox(height: 10),
            Padding(padding: const EdgeInsets.only(top: 10)),
            AddressText(),
            const SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                    vertical: 10.0, horizontal: 10.0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(color: Colors.black),
                ),
                hintText: '상세 길안내(예: 김밥천국 오른쪽 건물)',
                hintStyle: TextStyle(color: Colors.grey),
              ),
              style: TextStyle(fontSize: 11),
              onChanged: (value) {
                setState(() {
                  regionDetail = value;
                });
              },
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                const Text(
                  '품목 선택',style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const InformationItems()),
                    );
                    setState(() {
                      if (result != null) {
                        category = result['category'];
                        detail = result['detail'];
                        tone = result['tone'];
                        quantity = result['quantity'];
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 10),
                  ),
                  child: const Text('품명 선택'),
                ),
              ],
            ),
            SizedBox(height: 8),
            Container(width: 320,
                child: Divider(color: Colors.grey, thickness: 1.0)),
            Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ItemsRoundLabel(
                      text: '${category != null ? category : '없음'}',
                    ),
                    SizedBox(width: 8),
                    ItemsRoundLabel(
                      text: '${detail != null ? detail : '없음'}',
                    ),
                    SizedBox(width: 8),
                    ItemsRoundLabel(
                      text: '${tone != null ? tone : '없음'}',
                    ),
                    SizedBox(width: 8),
                    ItemsRoundLabel(
                      text: '${quantity != null ? '${quantity}대' : '없음'}',
                    ),
                  ],
                )),
            const SizedBox(height: 30),
            Row(
              children: [
                const Text('일정 선택', textAlign: TextAlign.left,
                  style: TextStyle(fontWeight: FontWeight.bold),),
              ],
            ),
            Container(width: 320,
                child: Divider(color: Colors.grey, thickness: 1.0)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    final pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (pickedDate != null) {
                      setState(() {
                        scheduleInfo =
                        '${pickedDate.year}-${pickedDate.month}-${pickedDate.day}';
                      });
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 10),
                  ),
                  child: const Text(
                    '일정 선택',
                    style: TextStyle(fontSize: 11),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      scheduleInfo = '일정 협의';
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 10),
                  ),
                  child: const Text(
                    '일정 협의',
                    style: TextStyle(fontSize: 11),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            ItemsRoundLabel(
              text: '${scheduleInfo.isNotEmpty ? scheduleInfo : '날짜 정보 없음'}',
            ),
            SizedBox(height: 30),
            Column(
              children: [
                const Row(
                  children: [
                    Text(
                      '금액 선택',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Container(width: 320,
                    child: Divider(color: Colors.grey, thickness: 1.0)),
                const SizedBox(height: 10),
                 Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(width: 50),
                    Text('가격'),
                    SizedBox(width: 30),
                    if (selectedType != '협의' && selectedType != '무대' && additionalType != '협의')
                      Container(
                        width: 150,
                        child: TextField(
                          controller: _priceController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          onChanged: (value) {
                            setState(() {
                              pricetext = int.tryParse(value) ?? 0;
                              price = pricetext.toString();
                            });
                          },
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 10.0, horizontal: 10.0),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.0),
                              borderSide: BorderSide(color: Colors.black),
                            ),
                            suffixText: '원',
                          ),
                        ),
                      ),
                    if(selectedType == '협의')
                      const ItemsRoundLabel(
                        text: '협의',
                      ),
                    if(selectedType == '무대')
                      const ItemsRoundLabel(
                        text: '무대',
                      ),
                    if(selectedType == '사토비' && additionalType == '협의')
                      const ItemsRoundLabel(
                        text: '사토비 협의',
                      ),
                    if(selectedType == '보조' && additionalType == '협의')
                      const ItemsRoundLabel(
                        text: '보조 협의',
                      ),

                    SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            pricetext = 0;
                            price = pricetext.toString();
                            _priceController.clear();
                          });
                        },
                        child: const Text('금액 초기화'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          minimumSize: const Size(30, 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5), // 각진 모양을 위해 반경을 0으로 설정
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          pricetext += 10000;
                          price = pricetext.toString();
                          _priceController.text = price;
                        });
                      },
                      child: const Text('+1만'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          pricetext += 50000;
                          price = pricetext.toString();
                          _priceController.text = price;
                          print(
                              'Button +5만 clicked, pricetext: $pricetext, price: $price');
                        });
                      },
                      child: const Text('+5만'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          pricetext += 100000;
                          price = pricetext.toString();
                          _priceController.text = price;
                        });
                      },
                      child: const Text('+10만'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          pricetext += 1000000;
                          price = pricetext.toString();
                          _priceController.text = price;
                        });
                      },
                      child: const Text('+100만'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => _updateTypes('협의'),
                      child: Text('협의'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedType == '협의' || additionalType == '협의'
                            ? Colors.yellow
                            : Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => _updateTypes('무대'),
                      child: Text('무대'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedType == '무대' ? Colors.yellow : Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => _updateTypes('보조'),
                      child: Text('보조'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedType == '보조' ? Colors.yellow : Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => _updateTypes('사토비'),
                      child: Text('사토비'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedType == '사토비' ? Colors.yellow : Colors.white,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 30),
                const Row(
                  children: [
                    Text(
                      '결재 조건',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Container(width: 320,
                    child: Divider(color: Colors.grey, thickness: 1.0)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('직불'),
                    SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          paymentDetail = '현금';
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: paymentDetail == '현금'
                            ? Colors.yellow
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(5), // 각진 모양을 위해 반경을 0으로 설정
                        ),
                      ),
                      child: const Text('현금'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          paymentDetail = '계좌이체';
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: paymentDetail == '계좌이체'
                            ? Colors.yellow
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(5), // 각진 모양을 위해 반경을 0으로 설정
                        ),
                      ),
                      child: const Text('계좌이체'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('후불'),
                    SizedBox(width: 20),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10.0,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              paymentDetail = '10일';
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: paymentDetail == '10일'
                                ? Colors.yellow
                                : Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            minimumSize: const Size(30, 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  5), // 각진 모양을 위해 반경을 0으로 설정
                            ),
                          ),
                          child: const Text('10일'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              paymentDetail = '15일';
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: paymentDetail == '15일'
                                ? Colors.yellow
                                : Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            minimumSize: const Size(30, 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  5), // 각진 모양을 위해 반경을 0으로 설정
                            ),
                          ),
                          child: const Text('15일'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              paymentDetail = '30일';
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: paymentDetail == '30일'
                                ? Colors.yellow
                                : Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            minimumSize: const Size(30, 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  5), // 각진 모양을 위해 반경을 0으로 설정
                            ),
                          ),
                          child: const Text('30일'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              paymentDetail = '45일';
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: paymentDetail == '45일'
                                ? Colors.yellow
                                : Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            minimumSize: const Size(30, 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  5), // 각진 모양을 위해 반경을 0으로 설정
                            ),
                          ),
                          child: const Text('45일'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              paymentDetail = '기타';
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: paymentDetail == '기타'
                                ? Colors.yellow
                                : Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            minimumSize: const Size(30, 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  5), // 각진 모양을 위해 반경을 0으로 설정
                            ),
                          ),
                          child: const Text('기타'),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 30),
            const Row(
              children: [
                Text(
                  '전화번호',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 8),
            Container(width: 320,
                child: Divider(color: Colors.grey, thickness: 1.0)),
            SizedBox(height: 15),
            TextField(
              controller: _storedPhoneController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                contentPadding:
                EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
                labelText: '내 번호',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
              enabled: isStoredPhoneActive,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _userPhoneController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                contentPadding:
                EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(color: Colors.black),
                ),
                labelText: '다른 번호 입력',
                prefixIcon: Icon(Icons.phone),
              ),
              enabled: !isStoredPhoneActive,
              onChanged: (value) {
                setState(() {
                  userEnteredPhone = value;
                });
              },
            ),
            ElevatedButton(
              onPressed: _togglePhoneInput,
              child: Text(isStoredPhoneActive ? '직접 입력' : '내 번호 입력'),
            ),
            const SizedBox(height: 20),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                print('게시물 타입: $informationType');
                print('제목: $title');
                print('내용: $content');
                print('도로명 주소: $regionNew');
                print('구 주소: $regionOld');
                print('상세 주소: $regionDetail');
                print('품목 확인: $category');
                print('세부 품목 확인: $detail');
                print('톤수 확인: $tone');
                print('대수 확인: $quantity');
                print('날짜 확인: $scheduleInfo');
                print('지불 기간 확인: $paymentDetail');
                print('가격 확인: $displayPrice');
                print('전화 번호 확인: $contactPhone');

                responseData = InformationRequest(
                    informationType: informationType,
                    title: title,
                    content: content,
                    regionNew: regionNew,
                    regionOld: regionOld,
                    regionDetail: regionDetail,
                    scheduleInfo: scheduleInfo,
                    price: displayPrice,
                    paymentDetail: paymentDetail,
                    contactPhone: contactPhone,
                    category: category,
                    detail: detail,
                    tone: tone,
                    quantity: quantity);

                try {
                  accessToken = await secureStorage.read(key: 'access_token');
                  refreshToken = await secureStorage.read(key: 'refresh_token');

                  if (accessToken != null && refreshToken != null) {
                    Response response = await informationAPI.createBoard(
                        accessToken!, refreshToken!, responseData!, imageFile);
                    if (response.statusCode == 200) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('게시물이 성공적으로 등록되었습니다.'),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.pop(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('게시물 등록에 실패했습니다. 다시 시도해주세요.'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('토큰을 불러오지 못했습니다. 다시 로그인해주세요.'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                } catch (e) {
                  print('게시물 등록 중 오류 발생: $e');
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('게시물 등록 중 오류가 발생했습니다. 다시 시도해주세요.'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: const Text('게시물 등록'),
            ),
          ],
        ),
      ),
    );
  }
}
