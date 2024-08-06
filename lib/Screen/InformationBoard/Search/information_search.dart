import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // for date formatting

class InformationsSearchPage extends StatefulWidget {
  const InformationsSearchPage({super.key});

  @override
  _InformationsSearchPageState createState() => _InformationsSearchPageState();
}

class _InformationsSearchPageState extends State<InformationsSearchPage> {
  DateTime _selectedDate = DateTime.now();
  final List<bool> _filters = List<bool>.generate(20, (int index) => false);

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: TextField(
            decoration: const InputDecoration(
              hintText: '검색',
              prefixIcon: Icon(Icons.search, color: Color(0xff7d7d7d)),
              hintStyle: TextStyle(color: Color(0xff7d7d7d)),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(8.0),
            ),
            onSubmitted: (String value){
              print('검색어: $value');
            },
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 상하차지 섹션
            _buildTypeSection('상/하차지', ['전체', '상차지', '하차지']),
            // 지역 섹션
            _buildFilterSection('지역', ['전체', '수도권', '경기도', '광역시']),
            // 품명 섹션
            _buildFilterSection('품명', [
              '전체',
              '일반 화물',
              '기타1',
              '기타2',
              '28mm철근',
              '40mm철근',
              '45mm철근',
              '기타3'
            ]),
            // 물량 섹션
            _buildAmountSection('물량', '25.5t', '+'),
            _buildAmountSection('톤수', '30대', '+'),
            // 일정 섹션
            _buildScheduleSection(),
            // 확인 버튼
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Add confirm action here
                },
                child: const Text('확인'),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black,
                  backgroundColor: Colors.yellow,
                  textStyle: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeSection(String title, List<String> filters) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, //가로축 왼쪽 기준으로 정렬
      children: [
        Text(title, style: TextStyle(fontSize: 18)),
        Wrap(
          spacing: 8.0,
          children: filters.map((filter) {
            return ChoiceChip(
              label: Text(filter),
              selected: _filters[filters.indexOf(filter)],
              onSelected: (bool selected) {
                setState(() {
                  _filters[filters.indexOf(filter)] = selected;
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
  Widget _buildFilterSection(String title, List<String> filters) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 18)),
        Wrap(
          spacing: 8.0,
          children: filters.map((filter) {
            return ChoiceChip(
              label: Text(filter),
              selected: _filters[filters.indexOf(filter)],
              onSelected: (bool selected) {
                setState(() {
                  _filters[filters.indexOf(filter)] = selected;
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildAmountSection(String title, String amount, String symbol) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 18)),
        Row(
          children: [
            Text(amount, style: TextStyle(fontSize: 18)),
            Spacer(),
            IconButton(
              icon: Icon(Icons.add),
              onPressed: () {
                // Add amount increase functionality here
              },
            ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildScheduleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('일정', style: TextStyle(fontSize: 18)),
        Wrap(
          spacing: 8.0,
          children: [
            ChoiceChip(
              label: Text('일정 선택'),
              selected: false,
              onSelected: (bool selected) {
                _selectDate(context);
              },
            ),
            ChoiceChip(
              label: Text('일정 없음'),
              selected: false,
              onSelected: (bool selected) {
                setState(() {
                  _selectedDate = DateTime.now();
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: InformationsSearchPage(),
  ));
}
