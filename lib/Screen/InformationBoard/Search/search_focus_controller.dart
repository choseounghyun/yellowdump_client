import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class SearchFocusController extends GetxController {
  final TextEditingController _controller = TextEditingController();

  TextEditingController get searchController => _controller;

  //완료버튼 클릭 시 결과화면으로 이동함
  void submitted(String value) {
    //결과화면은 페이지가 전환되야함.
    //Get.off(() => const SearchResult());
  }
}