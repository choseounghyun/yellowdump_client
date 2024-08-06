import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yellow_dump_client_android/Screen/InformationBoard/Search/information_search.dart';
import '../InformationBoard/Search/search_binding.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      floating: true,
      pinned: false,
      snap: true,
      toolbarHeight: 60.0, // SliverAppBar의 높이 설정
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: EdgeInsets.only(left: 16, right: 16, bottom: 8), // 패딩 설정
        title: InkWell(
          highlightColor: Colors.black12,
          borderRadius: BorderRadius.circular(30.0), // 둥근 모서리
          onTap: () {
            Get.to(() => const InformationsSearchPage(),
              transition: Transition.fadeIn,
              binding: SearchFocusBinding(),);
          },
          onLongPress: () {
            Get.to(() => const InformationsSearchPage(),
              transition: Transition.fadeIn,
              binding: SearchFocusBinding(),);
          },
          child: Container(
            height: 40, // 높이를 40으로 설정
            decoration: BoxDecoration(
              color: Colors.white, // 배경색을 흰색으로 설정
              borderRadius: BorderRadius.circular(30.0), // 둥근 모서리
              border: Border.all(color: Colors.grey), // 테두리 색상 및 두께 설정
            ),
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.0), // 아이콘과 텍스트 사이의 간격 설정
                  child: Icon(
                    Icons.search,
                    color: Color(0xff7d7d7d),
                    size: 20.0,
                  ),
                ),
                Expanded(
                  child: Text(
                    '원하는 정보를 검색해보세요.',
                    style: TextStyle(
                      color: Color(0xff7d7d7d), // 텍스트 색상을 회색으로 설정
                      fontWeight: FontWeight.w400,
                      fontFamily: "Roboto",
                      fontSize: 14.0,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60.0); // SliverAppBar의 높이 설정
}
