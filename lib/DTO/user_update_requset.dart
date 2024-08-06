class UserUpdateRequest{
  late String nickName;

  UserUpdateRequest({
    required this.nickName,
});
  Map<String, dynamic> toJson(){
    return{
      'nickName' : nickName,
    };
  }
}