import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class InformationContact extends StatefulWidget {
  const InformationContact({super.key});

  @override
  _InformationContactState createState() => _InformationContactState();
}

class _InformationContactState extends State<InformationContact> {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  String contactPhone = '';
  String userEnteredPhone = '';
  final TextEditingController _storedPhoneController = TextEditingController();
  final TextEditingController _userPhoneController = TextEditingController();
  bool isStoredPhoneActive = true;

  @override
  void initState() {
    super.initState();
    _loadPhoneNumber();
  }

  @override
  void dispose() {
    _storedPhoneController.dispose();
    _userPhoneController.dispose();
    super.dispose();
  }

  Future<void> _loadPhoneNumber() async {
    String? storedPhoneNumber = await secureStorage.read(key: 'phone_number');
    if (storedPhoneNumber != null) {
      setState(() {
        _storedPhoneController.text = storedPhoneNumber;
      });
    }
  }

  void _togglePhoneInput() {
    setState(() {
      isStoredPhoneActive = !isStoredPhoneActive;
    });
  }

  void _submitPhoneNumber() {
    if (isStoredPhoneActive) {
      Navigator.pop(context, _storedPhoneController.text);
    } else {
      Navigator.pop(context, _userPhoneController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('연락처'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '전화 번호',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _storedPhoneController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: '내 번호',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
              ),
              enabled: isStoredPhoneActive,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _userPhoneController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: '직접 입력',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
              ),
              enabled: !isStoredPhoneActive,
              onChanged: (value) {
                setState(() {
                  userEnteredPhone = value;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _togglePhoneInput,
              child: Text(isStoredPhoneActive ? '직접 입력' : '내 번호 입력'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitPhoneNumber,
              child: const Text('완료'),
            ),
          ],
        ),
      ),
    );
  }
}
