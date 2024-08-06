import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InformationEditItems extends StatefulWidget {
  final Map<String, String?> initialData;

  const InformationEditItems({Key? key, required this.initialData}) : super(key: key);

  @override
  _InformationEditItemsState createState() => _InformationEditItemsState();
}

class _InformationEditItemsState extends State<InformationEditItems> {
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
  String? tone;
  String? quantity;

  late TextEditingController quantityController;

  @override
  void initState() {
    super.initState();
    category = widget.initialData['category'];
    detail = widget.initialData['detail'];
    tone = widget.initialData['tone'];
    quantity = widget.initialData['quantity'];
    quantityController = TextEditingController(text: quantity?.replaceAll('대', ''));
  }

  @override
  void dispose() {
    quantityController.dispose();
    super.dispose();
  }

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
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    '품명',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(),
                  const SizedBox(height: 20),
                  const Text('품목 선택'),
                  DropdownButton<String>(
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
                        child: Text('품목 선택'),
                      ),
                      ...itemCategory
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('세부 품목', textAlign: TextAlign.center),
                  if (category != null)
                    DropdownButton<String>(
                      value: detail,
                      onChanged: (String? newValue) {
                        setState(() {
                          detail = newValue;
                        });
                      },
                      items: [
                        const DropdownMenuItem(
                          value: null,
                          child: Text('세부 품목 선택'),
                        ),
                        ...itemDetails[category!]!
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 20),
                  const Text(
                    '물량',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 20),
                  const Text('톤수', textAlign: TextAlign.center),
                  const SizedBox(width: 20),
                  DropdownButton<String>(
                    value: tone,
                    onChanged: (String? newValue) {
                      setState(() {
                        tone = newValue;
                      });
                    },
                    items: tonnage
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  const Text('물량', textAlign: TextAlign.center),
                  const SizedBox(height: 20),
                  TextField(
                    keyboardType: TextInputType.number,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    onChanged: (value) {
                      setState(() {
                        quantity = value + '대';
                      });
                    },
                    decoration: const InputDecoration(
                      labelText: '물량',
                      border: OutlineInputBorder(),
                      suffixText: '대',
                    ),
                    controller: quantityController,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, {
                        'category': category,
                        'detail': detail,
                        'tone': tone,
                        'quantity': quantity,
                      });
                    },
                    child: const Text('완료'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
