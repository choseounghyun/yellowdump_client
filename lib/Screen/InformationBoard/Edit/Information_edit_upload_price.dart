import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InformationEditUploadPrice extends StatefulWidget {
  const InformationEditUploadPrice({super.key});

  @override
  _InformationEditUploadPriceState createState() => _InformationEditUploadPriceState();
}

class _InformationEditUploadPriceState extends State<InformationEditUploadPrice> {
  String price = '';
  String paymentDetail = '';
  bool isNegotiate = false;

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
              '가격',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            if (!isNegotiate)
              TextField(
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (value) {
                  setState(() {
                    price = value;
                  });
                },
                decoration: const InputDecoration(
                  labelText: '가격(숫자만 입력)',
                  suffixText: '만원',
                ),
              ),
            if (isNegotiate)
              const Text(
                '협의',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isNegotiate = !isNegotiate;
                  if (isNegotiate) {
                    price = '협의';
                  }
                });
              },
              child: Text(isNegotiate ? '가격 입력' : '협의'),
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
              textAlign: TextAlign.center,),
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
                  'price': price,
                  'paymentDetail': paymentDetail,
                });
              },
              child: const Text('완료'),
            ),
          ],
        ),
      ),
    );
  }
}
