import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InformationEditUnloadPrice extends StatefulWidget {
  const InformationEditUnloadPrice({super.key});

  @override
  _InformationEditUnloadPriceState createState() => _InformationEditUnloadPriceState();
}

class _InformationEditUnloadPriceState extends State<InformationEditUnloadPrice> {
  String price = '';
  String selectedType = ''; // 협의, 무대, 보조, 사토비 중 하나를 선택하기 위한 변수
  String additionalType = ''; // 추가 협의 버튼
  String displayPrice = '';
  String paymentDetail = ''; // 선택한 결제 조건을 저장하는 변수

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
        title: const Text('결재'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '금액',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            if (selectedType != '협의' && selectedType != '무대' && additionalType != '협의')
              TextField(
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (value) {
                  setState(() {
                    price = value;
                    _updateDisplayPrice();
                  });
                },
                decoration: const InputDecoration(
                  labelText: '가격(숫자만 입력)',
                  suffixText: '원',
                ),
              ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _updateTypes('협의'),
                  child: Text('협의'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedType == '협의' || additionalType == '협의'
                        ? Colors.green
                        : Colors.grey,
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _updateTypes('무대'),
                  child: Text('무대'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedType == '무대' ? Colors.green : Colors.grey,
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _updateTypes('보조'),
                  child: Text('보조'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedType == '보조' ? Colors.green : Colors.grey,
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _updateTypes('사토비'),
                  child: Text('사토비'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedType == '사토비' ? Colors.green : Colors.grey,
                  ),
                ),
              ],
            ),


            const SizedBox(height: 20),
            Text(
              displayPrice,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              '결제 조건',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              '직불',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      paymentDetail = '현금';
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: paymentDetail == '현금'
                        ? Colors.green
                        : Colors.grey, // 선택된 경우 초록색, 아닌 경우 회색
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
                        ? Colors.green
                        : Colors.grey, // 선택된 경우 초록색, 아닌 경우 회색
                  ),
                  child: const Text('계좌이체'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              '후불',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      paymentDetail = '10일';
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: paymentDetail == '10일'
                        ? Colors.green
                        : Colors.grey, // 선택된 경우 초록색, 아닌 경우 회색
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10), // 내부 여백을 조정합니다.
                    minimumSize: const Size(30, 10),
                  ),
                  child: const Text('10일'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      paymentDetail = '15일';
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: paymentDetail == '15일'
                        ? Colors.green
                        : Colors.grey, // 선택된 경우 초록색, 아닌 경우 회색
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10), // 내부 여백을 조정합니다.
                    minimumSize: const Size(30, 10),
                  ),
                  child: const Text('15일'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      paymentDetail = '30일';
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: paymentDetail == '30일'
                        ? Colors.green
                        : Colors.grey, // 선택된 경우 초록색, 아닌 경우 회색
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10), // 내부 여백을 조정합니다.
                    minimumSize: const Size(30, 10),
                  ),
                  child: const Text('30일'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      paymentDetail = '45일';
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: paymentDetail == '45일'
                        ? Colors.green
                        : Colors.grey, // 선택된 경우 초록색, 아닌 경우 회색
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10), // 내부 여백을 조정합니다.
                    minimumSize: const Size(30, 10),
                  ),
                  child: const Text('45일'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      paymentDetail = '기타';
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: paymentDetail == '기타'
                        ? Colors.green
                        : Colors.grey, // 선택된 경우 초록색, 아닌 경우 회색
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10), // 내부 여백을 조정합니다.
                    minimumSize: const Size(30, 10),
                  ),
                  child: const Text('기타'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // 완료 버튼을 눌렀을 때 정보를 전달합니다.

                Navigator.pop(context, {
                  'price': displayPrice,
                  'paymentDetail': paymentDetail,
                });
                print("price: $displayPrice");
              },
              child: const Text('완료'),
            ),
          ],
        ),
      ),
    );
  }
}


