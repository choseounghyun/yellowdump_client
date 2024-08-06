class InformationShowResponse {
  final int informationId;
  final int userId;
  late final bool informationType;
  final String title;
  final String content;
  final String regionOld;
  final String regionNew;
  final String? regionDetail;
  final String scheduleInfo;
  final String price;
  final bool? paymentType;
  final String paymentDetail;
  final String contactPhone;
  final String createdAt;
  final String updatedAt;
  final List<Material> materials;
  final List<Image> images;
  final String phoneNumber;
  final String nickName;
  final String discriminator;

  InformationShowResponse({
    required this.informationId,
    required this.userId,
    required this.informationType,
    required this.title,
    required this.content,
    required this.regionOld,
    required this.regionNew,
    required this.regionDetail,
    required this.scheduleInfo,
    required this.price,
    required this.paymentType,
    required this.paymentDetail,
    required this.contactPhone,
    required this.createdAt,
    required this.updatedAt,
    required this.materials,
    required this.images,
    required this.phoneNumber,
    required this.nickName,
    required this.discriminator,
  });

  factory InformationShowResponse.fromJson(Map<String, dynamic> json) {
    var materialsFromJson = json['materials'] as List;
    List<Material> materialsList = materialsFromJson.map((i) => Material.fromJson(i)).toList();

    var imagesFromJson = json['images'] as List;
    List<Image> imagesList = imagesFromJson.map((i) => Image.fromJson(i)).toList();

    return InformationShowResponse(
      informationId: json['informationId'],
      userId: json['userId'],
      informationType: json['informationType'],
      title: json['title'],
      content: json['content'],
      regionOld: json['regionOld'],
      regionNew: json['regionNew'],
      regionDetail: json['regionDetail'],
      scheduleInfo: json['scheduleInfo'],
      price: json['price'],
      paymentType: json['paymentType'],
      paymentDetail: json['paymentDetail'] ??'',
      contactPhone: json['contactPhone'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      materials: materialsList,
      images: imagesList,
      phoneNumber: json['phoneNumber'],
      nickName: json['nickName'],
      discriminator: json['discriminator'],
    );
  }
}

class Material {
  final int materialId;
  final String category;
  final String detail;
  final String tone;
  final String quantity;

  Material({
    required this.materialId,
    required this.category,
    required this.detail,
    required this.tone,
    required this.quantity,
  });

  factory Material.fromJson(Map<String, dynamic> json) {
    return Material(
      materialId: json['materialId'],
      category: json['category'],
      detail: json['detail'],
      tone: json['tone'],
      quantity: json['quantity'],
    );
  }
}

class Image {
  final int imageId;
  final String imageUrl;

  Image({
    required this.imageId,
    required this.imageUrl,
  });

  factory Image.fromJson(Map<String, dynamic> json) {
    return Image(
      imageId: json['imageId'],
      imageUrl: json['imageUrl'],
    );
  }
}
