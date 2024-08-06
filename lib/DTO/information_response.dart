class InformationResponse {
  final int informationId;
  final int userId;
  final bool informationType;
  final String title;
  final String content;
  final String scheduleInfo;
  final String price;
  final bool? paymentType;
  final String paymentDetail;
  final String contactPhone;
  final String regionNew;
  final String regionOld;
  final String createdAt;
  final String updatedAt;
  final List<Material> materials;
  final List<Image> images;

  InformationResponse({
    required this.informationId,
    required this.userId,
    required this.informationType,
    required this.title,
    required this.content,
    required this.scheduleInfo,
    required this.price,
    required this.paymentType,
    required this.paymentDetail,
    required this.contactPhone,
    required this.regionNew,
    required this.regionOld,
    required this.createdAt,
    required this.updatedAt,
    required this.materials,
    required this.images,
  });

  factory InformationResponse.fromJson(Map<String, dynamic> json) {
    var imagesFromJson = json['images'] as List;
    List<Image> imagesList = imagesFromJson.map((i) => Image.fromJson(i)).toList();

    return InformationResponse(
      informationId: json['informationId'],
      userId: json['userId'],
      informationType: json['informationType'],
      title: json['title'] ?? '', // Provide a default value if null
      content: json['content'] ?? '', // Provide a default value if null
      scheduleInfo: json['scheduleInfo'] ?? '', // Provide a default value if null
      price: json['price'] ?? '', // Provide a default value if null
      paymentType: json['paymentType'],
      paymentDetail: json['paymentDetail'] ?? '', // Provide a default value if null
      contactPhone: json['contactPhone'] ?? '', // Provide a default value if null
      regionNew: json['regionNew'] ?? '',
      regionOld: json['regionOld'] ?? '',
      createdAt: json['createdAt'] ?? '', // Provide a default value if null
      updatedAt: json['updatedAt'] ?? '', // Provide a default value if null
      materials: (json['materials'] as List<dynamic>)
          .map((item) => Material.fromJson(item))
          .toList(),
      images: imagesList,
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
      category: json['category'] ?? '', // Provide a default value if null
      detail: json['detail'] ?? '', // Provide a default value if null
      tone: json['tone'] ?? '', // Provide a default value if null
      quantity: json['quantity'] ?? '', // Provide a default value if null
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