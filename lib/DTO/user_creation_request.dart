class UserCreationRequest {
  late String phoneNumber;
  late String nickName;

  UserCreationRequest({
    required this.phoneNumber,
    required this.nickName,
  });

  Map<String, dynamic> toJson(){
    return{
      'phoneNumber': phoneNumber,
      'nickName': nickName,
    };
  }
}
