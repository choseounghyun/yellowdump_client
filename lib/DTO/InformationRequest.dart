class InformationRequest {
  //정보방
  late bool informationType;
  String title = '';
  String content = '';

  //지역 정보
  String regionNew = '';
  String regionOld = '';
  String regionDetail='';
  //날짜 정보
  String scheduleInfo = '';

  //가격 정보
  String price = '';
  String paymentDetail = '';

  //연락처 정보
  String contactPhone = '';

  //품목 정보
  String? category = '';
  String? detail = '';
  String? tone = '';
  String? quantity = '';

  InformationRequest({
    required this.informationType,
    required this.title,
    required this.content,
    required this.regionNew,
    required this.regionOld,
    required this.regionDetail,
    required this.scheduleInfo,
    required this.price,
    required this.paymentDetail,
    required this.contactPhone,
    required this.category,
    required this.detail,
    required this.tone,
    required this.quantity,
  });

  Map<String, dynamic> toJson(){
    return{
      'informationType':informationType,
      'title':title,
      'content':content,
      'regionNew':regionNew,
      'regionOld':regionOld,
      'regionDetail':regionDetail,
      'scheduleInfo':scheduleInfo,
      'price':price,
      'paymentDetail':paymentDetail,
      'contactPhone':contactPhone,
      'category':category,
      'detail':detail,
      'tone':tone,
      'quantity':quantity,
    };
  }

}