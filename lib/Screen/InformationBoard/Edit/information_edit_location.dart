import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:remedi_kopo/remedi_kopo.dart';

class InformationEditLocation extends StatefulWidget {
  @override
  _InformationEditLocationState createState() => _InformationEditLocationState();
}

class _InformationEditLocationState extends State<InformationEditLocation> {
  TextEditingController _AddressController = TextEditingController();
  String regionNew = '';
  String regionOld = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text('지역'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: ListView(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(padding: const EdgeInsets.only(top: 10)),
                  AddressText(),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      // 완료 버튼을 눌렀을 때 정보를 전달합니다.
                      Navigator.pop(context, {
                        'regionNew': regionNew,
                        'regionOld': regionOld,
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
            regionOld =
                '${model.sido!} ${model.sigungu!} ${model.bname!}';
            print('선택한 주소 정보1: $regionNew');
            print('선택한 주소 정보2: $regionOld');
          });
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('주소', style: TextStyle(fontSize: 15, color: Colors.blueGrey)),
          TextFormField(
            enabled: false,
            decoration: InputDecoration(
              isDense: false,
            ),
            controller: _AddressController,
            style: TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }
}
