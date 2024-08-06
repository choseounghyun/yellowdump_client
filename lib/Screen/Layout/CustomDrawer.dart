import 'package:flutter/material.dart';

class CustomDrawer extends StatefulWidget {
  final ValueChanged<Map<String, String?>> onApplyFilter; // 필터 적용 시 호출할 콜백 함수

  const CustomDrawer({Key? key, required this.onApplyFilter}) : super(key: key);

  @override
  _CustomDrawerState createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  String? _informationType;
  String? _title;
  String? _content;
  String? _regionOld;
  String? _regionNew;
  String? _category;
  String? _detail;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            DropdownButtonFormField<String>(
              value: _informationType,
              onChanged: (value) {
                setState(() {
                  _informationType = value;
                });
              },
              decoration: InputDecoration(labelText: '상・하차지'),
              items: const [
                DropdownMenuItem(value: 'true', child: Text('상차지')),
                DropdownMenuItem(value: 'false', child: Text('하차지')),
              ],
            ),
            TextFormField(
              decoration: InputDecoration(labelText: '제목'),
              onChanged: (value) {
                setState(() {
                  _title = value;
                });
              },
            ),
            TextFormField(
              decoration: InputDecoration(labelText: '내용'),
              onChanged: (value) {
                setState(() {
                  _content = value;
                });
              },
            ),
            TextFormField(
              decoration: InputDecoration(labelText: '구주소'),
              onChanged: (value) {
                setState(() {
                  _regionOld = value;
                });
              },
            ),
            TextFormField(
              decoration: InputDecoration(labelText: '신주소'),
              onChanged: (value) {
                setState(() {
                  _regionNew = value;
                });
              },
            ),
            TextFormField(
              decoration: InputDecoration(labelText: '품목'),
              onChanged: (value) {
                setState(() {
                  _category = value;
                });
              },
            ),
            TextFormField(
              decoration: InputDecoration(labelText: '세부사항'),
              onChanged: (value) {
                setState(() {
                  _detail = value;
                });
              },
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the drawer
                widget.onApplyFilter({
                  'informationType': _informationType,
                  'title': _title,
                  'content': _content,
                  'regionOld': _regionOld,
                  'regionNew': _regionNew,
                  'category': _category,
                  'detail': _detail,
                });
              },
              child: Text('필터 적용'),
            ),
          ],
        ),
      ),
    );
  }
}
