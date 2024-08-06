class InformationUpdateRequest {
  late bool informationType;
  bool paymentType;
  String title = '';
  String content = '';
  String regionNew = '';
  String regionOld = '';
  String regionDetail='';
  String scheduleInfo = '';
  String price = '';
  String paymentDetail = '';
  String contactPhone = '';
  String? category = '';
  String? detail = '';
  String? tone = '';
  String? quantity = '';
  final List<String> deleteImageIds; // 새로 추가된 매개변수



  InformationUpdateRequest({
    required this.informationType,
    required this.paymentType,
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
    required this.deleteImageIds,
  });

  Map<String, dynamic> toJson() {
    return {
      'informationType': informationType,
      'title': title,
      'content': content,
      'regionNew': regionNew,
      'regionOld': regionOld,
      'regionDetail' : regionDetail,
      'scheduleInfo': scheduleInfo,
      'paymentType': paymentType,
      'price': price,
      'paymentDetail': paymentDetail,
      'contactPhone': contactPhone,
      'category': category,
      'detail': detail,
      'tone': tone,
      'quantity': quantity,
      'deleteImageIds': deleteImageIds,
    };
  }
}
