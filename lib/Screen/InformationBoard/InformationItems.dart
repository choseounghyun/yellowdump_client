import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InformationItems extends StatefulWidget {
  const InformationItems({super.key});

  @override
  _InformationItemsState createState() => _InformationItemsState();
}

class _InformationItemsState extends State<InformationItems> {
  final List<String> itemCategory = ['토사', '돌', '골재', '모래', '폐기물', '재생골재'];
  String? category;
  String? detail;
  final Map<String, List<String>> itemDetails = {
    '토사': ['토사', '양질토', '다질토', '조경토', '뻘', '불량토', '기타'],
    '돌': ['원석', '풍암', '조경석', '기타'],
    '골재': ['25mm 쇄석', '40mm 쇄석', '석분', '40mm 혼합', '기타'],
    '모래': ['마사', '모래', '중사', '미장사', '기타'],
    '폐기물': ['오염토', '건설폐기물', '혼합폐기물', '보도블럭', '기타'],
    '재생골재': ['재생알골재', '재생혼합', '재생석분', '기타'],
  };
  final List<String> tonnage = ['25.5t', '15t', '기타'];
  String? tone = '25.5t';
  String? quantity = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('품목 입력'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                '품명 선택',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 5),
              const Divider(thickness: 1, color: Color(0xffeeeeee)),
              const SizedBox(height: 5),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(5),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: category,

                    onChanged: (String? newValue) {
                      setState(() {
                        category = newValue;
                        detail = null;
                      });
                    },
                    items: [
                      const DropdownMenuItem(
                        value: null,

                        child: Text('품목 선택', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                      ),
                      ...itemCategory.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                        );
                      }).toList(),
                    ],
                    isExpanded: true,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              if (category != null) ...[
                const Text(
                  '세부 품명 선택',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 5),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: detail,
                      onChanged: (String? newValue) {
                        setState(() {
                          detail = newValue;
                        });
                      },
                      items: [
                        const DropdownMenuItem(
                          value: null,
                          child: Text('세부 품목 선택', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                        ),
                        ...itemDetails[category!]!
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                          );
                        }).toList(),
                      ],
                      isExpanded: true,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 30),
              const Text(
                '물량 선택',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 5),
              const Divider(thickness: 1, color: Color(0xffeeeeee)),
              const SizedBox(height: 5),
              const Text('톤수 선택', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 5),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(5),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: tone,
                    onChanged: (String? newValue) {
                      setState(() {
                        tone = newValue;
                      });
                    },
                    items: tonnage.map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                      );
                    }).toList(),
                    isExpanded: true,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              const Text('물량 입력', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 5),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      onChanged: (value) {
                        setState(() {
                          quantity = value;
                        });
                      },
                      decoration: const InputDecoration(
                        labelText: '물량 입력',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text('대', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                ],
              ),
              const SizedBox(height: 50),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xfffff851),
                    minimumSize: const Size(369, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    print('선택한 품목: $category');
                    print('세부 품목: $detail');
                    print('톤수: $tone');
                    print('물량: $quantity');
                    Navigator.pop(context, {
                      'category': category,
                      'detail': detail,
                      'tone': tone,
                      'quantity': quantity,
                    });
                  },
                  child: const Text(
                    '확인',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
