class InformationDTO {
  final int informationId;
  final int userId;
  final String phoneNumber;
  final String nickName;
  final String discriminator;
  final bool informationType;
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
  final List<MaterialDTO> materials;
  final List<InformationImageDTO> images;

  InformationDTO({
    required this.informationId,
    required this.userId,
    required this.phoneNumber,
    required this.nickName,
    required this.discriminator,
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
  });

  factory InformationDTO.fromJson(Map<String, dynamic> json) {
    return InformationDTO(
      informationId: json['informationId'],
      userId: json['userId'],
      phoneNumber: json['phoneNumber'] ?? '', // Provide a default value if null
      nickName: json['nickName'] ?? '', // Provide a default value if null
      discriminator: json['discriminator'] ?? '', // Provide a default value if null
      informationType: json['informationType'],
      title: json['title'] ?? '', // Provide a default value if null
      content: json['content'] ?? '', // Provide a default value if null
      regionOld: json['regionOld'] ?? '', // Provide a default value if null
      regionNew: json['regionNew'] ?? '', // Provide a default value if null
      regionDetail: json['regionDetail'] ?? '',
      scheduleInfo: json['scheduleInfo'] ?? '', // Provide a default value if null
      price: json['price'] ?? '', // Provide a default value if null
      paymentType: json['paymentType'],
      paymentDetail: json['paymentDetail'] ?? '', // Provide a default value if null
      contactPhone: json['contactPhone'] ?? '', // Provide a default value if null
      createdAt: json['createdAt'] ?? '', // Provide a default value if null
      updatedAt: json['updatedAt'] ?? '', // Provide a default value if null
      materials: (json['materials'] as List<dynamic>)
          .map((item) => MaterialDTO.fromJson(item))
          .toList(),
      images: (json['images'] as List<dynamic>)
          .map((item) => InformationImageDTO.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'informationId': informationId,
      'userId': userId,
      'phoneNumber': phoneNumber,
      'nickName': nickName,
      'discriminator': discriminator,
      'informationType': informationType,
      'title': title,
      'content': content,
      'regionOld': regionOld,
      'regionNew': regionNew,
      'scheduleInfo': scheduleInfo,
      'price': price,
      'paymentType': paymentType,
      'paymentDetail': paymentDetail,
      'contactPhone': contactPhone,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'materials': materials.map((item) => item.toJson()).toList(),
      'images': images.map((item) => item.toJson()).toList(),
    };
  }
}

class MaterialDTO {
  final int materialId;
  final String category;
  final String detail;
  final String tone;
  final String quantity;

  MaterialDTO({
    required this.materialId,
    required this.category,
    required this.detail,
    required this.tone,
    required this.quantity,
  });

  factory MaterialDTO.fromJson(Map<String, dynamic> json) {
    return MaterialDTO(
      materialId: json['materialId'],
      category: json['category'] ?? '', // Provide a default value if null
      detail: json['detail'] ?? '', // Provide a default value if null
      tone: json['tone'] ?? '', // Provide a default value if null
      quantity: json['quantity'] ?? '', // Provide a default value if null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'materialId': materialId,
      'category': category,
      'detail': detail,
      'tone': tone,
      'quantity': quantity,
    };
  }
}

class InformationImageDTO {
  final int imageId;
  final String imageUrl;

  InformationImageDTO({
    required this.imageId,
    required this.imageUrl,
  });

  factory InformationImageDTO.fromJson(Map<String, dynamic> json) {
    return InformationImageDTO(
      imageId: json['imageId'],
      imageUrl: json['imageUrl'] ?? '', // Provide a default value if null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'imageId': imageId,
      'imageUrl': imageUrl,
    };
  }
}
