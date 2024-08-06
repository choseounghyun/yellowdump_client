class UserCreationResponse {
  final int? id;
  final String? phoneNumber;
  final String? nickName;
  final String? accessToken;
  final String? refreshToken;
  final String? discriminator;
  final int? expiresIn;

  UserCreationResponse({
    this.id,
    this.phoneNumber,
    this.nickName,
    this.accessToken,
    this.refreshToken,
    this.discriminator,
    this.expiresIn,
  });

  factory UserCreationResponse.fromJson(Map<String, dynamic> json) {
    return UserCreationResponse(
      id: json['id'] as int?,
      phoneNumber: json['phoneNumber'] as String?,
      nickName: json['nickName'] as String?,
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      discriminator: json['discriminator'] as String?,
      expiresIn: json['expiresIn'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['phoneNumber'] = phoneNumber;
    data['nickName'] = nickName;
    data['accessToken'] = accessToken;
    data['refreshToken'] = refreshToken;
    data['discriminator'] = discriminator;
    data['expiresIn'] = expiresIn;
    return data;
  }
}
