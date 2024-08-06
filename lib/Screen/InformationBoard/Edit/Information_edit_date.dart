import 'package:flutter/material.dart';

class InformationEditDate extends StatefulWidget {
  const InformationEditDate({super.key});

  @override
  _InformationEditDateState createState() => _InformationEditDateState();
}

class _InformationEditDateState extends State<InformationEditDate> {
  String scheduleInfo ='';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('일정 선택'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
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
              child: const Text(
                '일정 선택',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  scheduleInfo = '일정 협의';
                });
              },
              child: const Text(
                '일정 협의',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              '일정: $scheduleInfo',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // 완료 버튼을 눌렀을 때 정보를 전달합니다.
                Navigator.pop(context,scheduleInfo );
              },
              child: const Text('완료'),
            ),
          ],
        ),
      ),
    );
  }
}
