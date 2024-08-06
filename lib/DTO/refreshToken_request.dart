import 'dart:ffi';

class RefreshTokenRequest{
  late Long userId;
  late String refreshToken;
  late DateTime expiryDate;

  RefreshTokenRequest({
    required this.userId,
    required this.refreshToken,
    required this.expiryDate,
});
  Map<String,dynamic> toJosn() {
    return {
      'userId': userId,
      'refreshToken': refreshToken,
      'expiryDate': expiryDate
    };
  }
}