import 'package:flutter/material.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  CustomBottomNavigationBar({
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.mail_rounded),
          label: '덤프톡',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_shipping_sharp),
          label: '주문하기',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.menu),
          label: '메뉴',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_phone_rounded),
          label: '고객센터',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: '내 정보',
        ),
      ],
      currentIndex: selectedIndex, // 현재 선택된 항목의 인덱스
      selectedItemColor: Colors.green, // 선택된 항목의 색상
      unselectedItemColor: Colors.grey.shade500, // 선택되지 않은 항목의 색상
      backgroundColor: Colors.grey[900], // 네비게이션 바 배경 색상
      type: BottomNavigationBarType.fixed, // 모든 항목의 너비를 동일하게 설정
      onTap: onItemTapped, // 항목 선택 시 호출되는 함수
    );
  }
}
