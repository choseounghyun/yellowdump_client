import 'package:flutter/material.dart';
import 'package:yellow_dump_client_android/Screen/InformationBoard/Upload/information_upload_create.dart';

import '../InformationBoard/Unload/information_unload_create.dart';

class CustomFab extends StatefulWidget {
  final bool isExpanded;
  final AnimationController animationController;
  final VoidCallback toggleFab;

  CustomFab({
    required this.isExpanded,
    required this.animationController,
    required this.toggleFab,
  });

  @override
  _CustomFabState createState() => _CustomFabState();
}

class _CustomFabState extends State<CustomFab> {
  // 글쓰기 옵션을 표시하는 함수입니다.
  void _showPostOptions(BuildContext context) {
    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        MediaQuery.of(context).size.width - 56.0,
        MediaQuery.of(context).size.height - 275.0, // 상차지, 하차지 박스 위치 조절
        16.0,
        80.0,
      ),
      items: [
        PopupMenuItem(
          child: ListTile(
            leading: Icon(Icons.location_on),
            title: Text('상차지'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => InformationUploadCreate()), // SuperchargedPage로 이동
              );
            },
          ),
        ),
        PopupMenuItem(
          child: ListTile(
            leading: Icon(Icons.add_home_rounded),
            title: Text('하차지'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => InformationUnloadCreate()), // SuperchargedPage로 이동
              );
            },
          ),
        ),
      ],
    ).whenComplete(() {
      setState(() {
        widget.toggleFab();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        widget.toggleFab();
        if (widget.isExpanded) {
          _showPostOptions(context); // 글쓰기 옵션을 표시합니다.
        }
      },
      backgroundColor: Colors.green,
      icon: Icon(Icons.add),
      label: widget.isExpanded ? Container() : Text("글쓰기"),
    );
  }
}
