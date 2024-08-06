import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yellow_dump_client_android/Screen/InformationBoard/Upload/information_upload_create.dart';
import '../InformationBoard/Unload/information_unload_create.dart';
import '../Login/login_page.dart';
import '../MyPage/my_Information_page.dart';

import 'appbar.dart'; // 기존의 CustomAppBar를 사용하는 부분
import 'custom_bottom_navigation_bar.dart';
import 'custom_fab.dart';
import 'custom_body.dart'; // CustomBody 클래스 임포트
import 'custome_drawer.dart'; // CustomDrawer 클래스 임포트

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  bool _isExpanded = false;
  late AnimationController _animationController;
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage(); // FlutterSecureStorage 인스턴스 생성

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );
    _loginCheck();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loginCheck() async {
    try {
      String? accessToken = await secureStorage.read(key: 'access_token');
      if (accessToken == null || accessToken.isEmpty) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginPage()),
        );
      }
    } catch (e) {
      // Handle any errors that may occur while reading the token
      print('Error checking login status: $e');
    }
  }

  void _onItemTapped(int index) async {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
      // Handle item 0 tap
        break;
      case 1:
      // Handle item 1 tap
        break;
      case 2:
      // Handle item 2 tap
        break;
      case 3:
        const phoneNumber = 'tel:15778457';
        try {
          if (await canLaunch(phoneNumber)) {
            await launch(phoneNumber);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('전화를 걸 수 없습니다.')),
            );
          }
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('전화 걸기에 실패했습니다.')),
          );
        }
        break;
      case 4:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MyInformationPage()),
        );
        break;
    }
  }

  void _toggleFab() {
    setState(() {
      _isExpanded = !_isExpanded;
    });

    if (_isExpanded) {
      _animationController.forward();
      _showPostOptions(context);
    } else {
      _animationController.reverse();
    }
  }

  void _showPostOptions(BuildContext context) {
    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        MediaQuery.of(context).size.width - 56.0,
        MediaQuery.of(context).size.height - 275.0,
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
                MaterialPageRoute(builder: (context) => InformationUploadCreate()),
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
                MaterialPageRoute(builder: (context) => InformationUnloadCreate()),
              );
            },
          ),
        ),
      ],
    ).whenComplete(() {
      setState(() {
        _isExpanded = false;
        _animationController.reverse();
      });
    });
  }

  void _applyFilter(Map<String, String?> filterData) {
    setState(() {
      // 필터 데이터를 이용해 상태 갱신
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: CustomDrawer(onApplyFilter: _applyFilter),
      bottomNavigationBar: CustomBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: CustomFab(
          isExpanded: _isExpanded,
          animationController: _animationController,
          toggleFab: _toggleFab,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: CustomScrollView(
        slivers: [
          CustomAppBar(), // SliverAppBar를 사용한 CustomAppBar
          SliverFillRemaining(
            child: CustomBody(refreshNotifier: _refreshNotifier), // CustomBody를 SliverFillRemaining로 감싸기
          ),
        ],
      ),
    );
  }

  void _refreshNotifier() {
    setState(() {}); // 화면을 다시 그리도록 setState 호출
  }
}
