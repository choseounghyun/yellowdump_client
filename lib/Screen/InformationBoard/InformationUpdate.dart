import 'package:flutter/material.dart';

import '../../DTO/InformationResponse.dart';
import '../../Util/informationAPI.dart';


class InformationUpdate extends StatefulWidget {
  final InformationResponse post;

  const InformationUpdate({super.key, required this.post});

  @override
  _InformationUpdate createState() => _InformationUpdate();
}

class _InformationUpdate extends State<InformationUpdate> {
  InformationAPI informationAPI = InformationAPI();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width; // 화면의 가로 크기를 가져옴

    return Scaffold(
      appBar: AppBar(
        title: const Text('정보방'),
        backgroundColor: Colors.yellow,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          // Align text to the left
          children: [
            Container(
              width: screenWidth - 40,
              padding: const EdgeInsets.all(20.0),
              // Add padding inside the container
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.yellow,
                  width: 3,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // Align text to the left
                children: [
                  Text(
                    '분류 : ${widget.post.informationType == true ? '상차지' : '하차지'}',
                    textAlign: TextAlign.left,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '날짜 : ${widget.post.scheduleInfo.isNotEmpty ? widget.post.scheduleInfo : '일정 협의'}',
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '지역 : ${widget.post.regionNew.isNotEmpty ? widget.post.regionNew : '위치 협의'}',
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  ...widget.post.materials.map((material) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5.0),
                      child: Text(
                        '품목 : ${material.category.isNotEmpty ? material.category : '없음'}\n'
                            '세부 품목 : ${material.detail.isNotEmpty ? material.detail : '없음'}\n'
                            '톤 수 : ${material.tone.isNotEmpty ? material.tone : '없음'}\n'
                            '대수 : ${material.quantity.isNotEmpty ? material.quantity : '없음'}',
                        textAlign: TextAlign.left,
                      ),
                    );
                  }).toList(),
                  const SizedBox(height: 10),
                  Text(
                    '지불 방식 : ${widget.post.paymentType == true ? '직불' : '후불'}',
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '기간/방법 : ${widget.post.paymentDetail.isNotEmpty ? widget.post.paymentDetail : '없음'}',
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '가격 : ${widget.post.price.isNotEmpty ? widget.post.price : '없음'}',
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '연락처 : ${widget.post.contactPhone.isNotEmpty ? widget.post.contactPhone : '없음'}',
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '제목',
              textAlign: TextAlign.left,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              width: screenWidth - 40,
              padding: const EdgeInsets.all(20.0),
              // Add padding inside the container
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.yellow,
                  width: 3,
                ),
              ),
              child: Text(
                widget.post.title.isNotEmpty ? widget.post.title : '없음',
                textAlign: TextAlign.left,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '내용',
              textAlign: TextAlign.left,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              width: screenWidth - 40,
              padding: const EdgeInsets.all(20.0),
              // Add padding inside the container
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.yellow,
                  width: 3,
                ),
              ),
              child: Text(
                widget.post.content.isNotEmpty ? widget.post.content : '없음',
                textAlign: TextAlign.left,
              ),
            ),
            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}
