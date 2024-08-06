import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../DTO/information_DTO.dart';
import '../../DTO/information_show_response.dart' as dto;
import '../../Util/informationAPI.dart';
import '../Layout/button/items_round_label.dart';
import 'Edit/irnformation_unload_edit.dart';
import 'Edit/irnformation_upload_edit.dart';

class InformationDetail extends StatefulWidget {
  final int postId;
  final String? accessToken;
  final String? refreshToken;

  const InformationDetail({
    Key? key,
    required this.postId,
    this.accessToken,
    this.refreshToken,
  }) : super(key: key);

  @override
  _InformationDetailState createState() => _InformationDetailState();
}

class _InformationDetailState extends State<InformationDetail> {
  InformationAPI informationAPI = InformationAPI();
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  late Future<Response<dynamic>> _postDetailsFuture;
  String? nickName;
  String? discriminator;
  bool isUserMatched = false;
  String? postAuthorNickName;
  String? postAuthorDiscriminator;

  @override
  void initState() {
    super.initState();
    // Initialize the future for the post details
    _postDetailsFuture = loadUserDataAndFetchPostDetails();
  }

  Future<Response<dynamic>> loadUserDataAndFetchPostDetails() async {
    try {
      // 사용자 정보 불러오기
      nickName = await secureStorage.read(key: 'nick_name') ?? '';
      discriminator = await secureStorage.read(key: 'discriminator') ?? '';
      print('User NickName: $nickName');
      print('User PhoneNumber: $discriminator');

      // 게시물 정보 불러오기
      Response<dynamic> response = await informationAPI.show(
        widget.accessToken!,
        widget.refreshToken!,
        widget.postId,
      );
      final post = dto.InformationShowResponse.fromJson(response.data!);
      postAuthorNickName = post.nickName;
      postAuthorDiscriminator = post.discriminator;

      // 사용자와 게시물 작성자 비교
      isUserMatched = (nickName == postAuthorNickName &&
          discriminator == postAuthorDiscriminator);

      // 사용자 정보와 게시물 작성자 정보 로그로 출력
      print('User NickName: $nickName');
      print('User PhoneNumber: $discriminator');
      print('Post Author NickName: $postAuthorNickName');
      print('Post Author PhoneNumber: $postAuthorDiscriminator');
      print('isUserMatched: $isUserMatched');

      return response;
    } catch (e) {
      print('Failed to fetch post details: $e');
      throw Exception('Failed to fetch post details');
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('정보방'),
        backgroundColor: Colors.yellow,
      ),
      body: FutureBuilder<Response<dynamic>>(
        future: _postDetailsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('에러 발생: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data?.data == null) {
            return const Center(child: Text('데이터 없음'));
          } else {
            final post =
                dto.InformationShowResponse.fromJson(snapshot.data!.data);

            return SingleChildScrollView(
              //padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 이미지 슬라이더
                  if (post.images.isNotEmpty)
                    CarouselSlider(
                      options: CarouselOptions(
                        enlargeCenterPage: true,
                        enableInfiniteScroll: false,
                        initialPage: 0,
                        autoPlay: false,
                        viewportFraction: 1.0,
                      ),
                      items: post.images.map((image) {
                        return Builder(
                          builder: (BuildContext context) {
                            return Container(
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: image.imageUrl.isNotEmpty
                                  ? Image.network(
                                      image.imageUrl,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Image.asset(
                                          'assets/images/dumptalk_main.png',
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                        );
                                      },
                                    )
                                  : Image.asset(
                                      'assets/images/dumptalk_main.png',
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                            );
                          },
                        );
                      }).toList(),
                    )
                  else
                    Container(
                      width: screenWidth,
                      padding: const EdgeInsets.all(0),
                      child: Image.asset(
                        'assets/images/dumptalk_main.png',
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  Container(
                    width: screenWidth,
                    padding: const EdgeInsets.all(20.0),
                    decoration: const BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child:Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundImage: AssetImage('assets/images/dumptalk_main.png'), // 프로필 이미지
                              radius: 30,
                            ),
                            SizedBox(width: 20),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  post.nickName,
                                  style: TextStyle(
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  post.phoneNumber ?? '',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  post.discriminator ?? '',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Container(
                            padding: EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              color: Colors.yellow,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              post.informationType ? '상차지' : '하차지',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                        )
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //제목
                        Text(
                          post.title.isNotEmpty ? post.title : '없음',
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              color: const Color(0xff000000),
                              fontWeight: FontWeight.w700,
                              fontFamily: "Roboto",
                              fontStyle: FontStyle.normal,
                              fontSize: 20.0),
                        ),
                        SizedBox(height: 30),
                        //내용
                        Text(
                          post.content.isNotEmpty ? post.content : '없음',
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              color: const Color(0xff000000),
                              fontWeight: FontWeight.w400,
                              fontFamily: "Roboto",
                              fontStyle: FontStyle.normal,
                              fontSize: 16.0),
                        ),
                        SizedBox(height: 35),
                        //품명
                        const Text(
                          "품명",
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: "Roboto",
                              fontStyle: FontStyle.normal,
                              fontSize: 16.0),
                        ),
                        SizedBox(height: 10),
                        ...post.materials.map((material) {
                          return Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 5.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  ItemsRoundLabel(
                                      text:
                                          '${material.category.isNotEmpty ? material.category : '없음'}',
                                      color: Colors.black),
                                  SizedBox(width: 8),
                                  ItemsRoundLabel(
                                      text:
                                          '${material.detail.isNotEmpty ? material.detail : '없음'}',
                                      color: Colors.black),
                                  SizedBox(width: 8),
                                  ItemsRoundLabel(
                                      text:
                                          ' ${material.tone.isNotEmpty ? material.tone : '없음'}',
                                      color: Colors.black),
                                  SizedBox(width: 8),
                                  ItemsRoundLabel(
                                      text:
                                          '${material.quantity.isNotEmpty ? material.quantity : '없음'}',
                                      color: Colors.black),
                                ],
                              ));
                        }).toList(),
                        SizedBox(height: 25),
                        const Text(
                          "일정 선택",
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: "Roboto",
                              fontStyle: FontStyle.normal,
                              fontSize: 16.0),
                        ),
                        SizedBox(height: 10),
                        ItemsRoundLabel(
                          text:
                              '${post.scheduleInfo.isNotEmpty ? post.scheduleInfo : '일정 협의'}',
                        ),
                        SizedBox(height: 35),
                        const Text(
                          "금액 선택",
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: "Roboto",
                              fontStyle: FontStyle.normal,
                              fontSize: 16.0),
                        ),
                        SizedBox(height: 10),
                        Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(width: 15),
                                Text('가격'),
                                SizedBox(width: 20),
                                ItemsRoundLabel(
                                    text:
                                        '${post.price.isNotEmpty ? post.price : '없음'}',
                                    color: Colors.black),
                                SizedBox(width: 15),
                                /*ItemsRoundLabel(
                                    text:
                                        '${post.paymentType == null ? '' : (post.paymentType! ? '선불' : '후불')}',
                                    color: Colors.black),

                                 */
                              ],
                            )),
                        SizedBox(height: 5),
                        Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(width: 15),
                                Text(
                                  '${post.paymentType == null ? '선택 없음' : (post.paymentType! ? '선불' : '후불')}',
                                ),
                                SizedBox(width: 20),
                                ItemsRoundLabel(
                                    text:
                                        '${post.paymentDetail.isNotEmpty ? post.paymentDetail : '없음'}',
                                    color: Colors.black),
                              ],
                            )),
                        SizedBox(height: 35 ),
                        const Text(
                          "지역",
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: "Roboto",
                              fontStyle: FontStyle.normal,
                              fontSize: 16.0),
                        ),
                        SizedBox(height: 10 ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.black, // 테두리 색상
                              width: 2.0, // 테두리 두께
                            ),
                            borderRadius:
                                BorderRadius.circular(7.0), // 모서리 둥글기 (옵션)
                          ),
                          padding: const EdgeInsets.all(8.0), // 내부 여백
                          child: Text(
                            post.regionNew.isNotEmpty ? post.regionNew : '위치 정보 없음',
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontFamily: "Roboto",
                              fontStyle: FontStyle.normal,
                              fontSize: 14.0,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10), // Text 위젯 사이의 간격
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.black,
                              width: 2.0,
                            ),
                            borderRadius: BorderRadius.circular(7.0),
                          ),
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            post.regionDetail?.isEmpty ?? true
                                ? '위치 정보 없음'
                                : post.regionDetail!,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontFamily: "Roboto",
                              fontStyle: FontStyle.normal,
                              fontSize: 14.0,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                        // 수정 및 삭제 버튼 추가
                        if (isUserMatched)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  InformationDTO informationDTO =
                                      InformationDTO(
                                    informationId: post.informationId,
                                    userId: post.userId,
                                    phoneNumber: post.phoneNumber,
                                    nickName: post.nickName,
                                    discriminator: post.discriminator,
                                    informationType: post.informationType,
                                    title: post.title,
                                    content: post.content,
                                    regionOld: post.regionOld,
                                    regionNew: post.regionNew,
                                    regionDetail: post.regionDetail,
                                    scheduleInfo: post.scheduleInfo,
                                    price: post.price,
                                    paymentType: post.paymentType,
                                    paymentDetail: post.paymentDetail,
                                    contactPhone: post.contactPhone,
                                    createdAt: post.createdAt,
                                    updatedAt: post.updatedAt,
                                    materials: post.materials
                                        .map((material) => MaterialDTO(
                                              materialId: material.materialId,
                                              category: material.category,
                                              detail: material.detail,
                                              tone: material.tone,
                                              quantity: material.quantity,
                                            ))
                                        .toList(),
                                    images: [],
                                  );
                                  if(post.informationType) {
                                    Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => InformationUploadEdit(
                                          postData: informationDTO),
                                    ),
                                  );
                                  } else{
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => InformationUnloadEdit(
                                            postData: informationDTO),
                                      ),
                                    );
                                  }

                                },
                                child: const Text('수정'),
                              ),
                              ElevatedButton(
                                onPressed: () async {
                                  Response response =
                                      await informationAPI.deletedBoard(
                                    widget.accessToken!,
                                    widget.refreshToken!,
                                    post.informationId,
                                  );
                                  if (response.statusCode == 200) {
                                    Navigator.of(context)
                                        .pop(true); // true 값을 반환하여 삭제 성공을 알림
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            'Failed to delete post: ${response.statusMessage}'),
                                      ),
                                    );
                                  }
                                },
                                child: const Text('삭제'),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
