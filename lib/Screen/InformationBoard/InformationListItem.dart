import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/intl.dart';
import '../../DTO/InformationResponse.dart' hide Image;
import '../Layout/button/items_round_label.dart';
import '../Layout/button/list_text_label.dart';
import 'InformationDetail.dart';

class PostListItem extends StatelessWidget {
  final InformationResponse post;
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  const PostListItem({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    String formattedDate = '';
    String? accessToken;
    String? refreshToken;

    try {
      final DateTime parsedDate = DateTime.parse(post.createdAt);
      formattedDate = DateFormat('yyyy-MM-dd').format(parsedDate);
    } catch (e) {
      formattedDate = '날짜 없음';
    }

    return GestureDetector(
      onTap: () async {
        accessToken = await secureStorage.read(key: 'access_token');
        refreshToken = await secureStorage.read(key: 'refresh_token');

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => InformationDetail(
              postId: post.informationId,
              accessToken: accessToken,
              refreshToken: refreshToken,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(0.0),
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              offset: Offset(0, 1),
              blurRadius: 6.0,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 왼쪽 이미지 섹션
            if (post.images.isNotEmpty)
              Container(
                width: 130,
                height: 140,
                child: CarouselSlider(
                  options: CarouselOptions(
                    enlargeCenterPage: true,
                    enableInfiniteScroll: false,
                    initialPage: 0,
                    autoPlay: false,
                    viewportFraction: 1.0,
                    height: 140.0,
                  ),
                  items: post.images.map((image) {
                    return Builder(
                      builder: (BuildContext context) {
                        return Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: image.imageUrl.isNotEmpty
                                ? Image.network(
                              image.imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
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
                            ),
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
              )
            else
              Container(
                width: 130,
                height: 140,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  image: DecorationImage(
                    image: AssetImage('assets/images/dumptalk_main.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

            // 오른쪽 텍스트 및 정보 섹션
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            post.title,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.yellow,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            post.informationType ? '상차지' : '하차지',
                            style: TextStyle(
                                fontSize: 9, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      post.content,
                      style: TextStyle(fontSize: 11),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 20),
                    if (post.materials.isNotEmpty)
                      Column(
                        children: post.materials
                            .map((material) => Wrap(
                          spacing: 6.0,
                          runSpacing: 4.0,
                          children: [
                            ListTextLabel(
                              text:
                              '${post.scheduleInfo.isNotEmpty ? post.scheduleInfo : '일정 없음'}',
                            ),
                            ListTextLabel(
                              text:
                              '${post.regionOld.isNotEmpty ? post.regionOld : '지역 정보 없음'}',
                            ),
                            ListTextLabel(
                                text:
                                '${material.category.isNotEmpty ? material.category : ''}'),
                            ListTextLabel(
                              text:
                              '${material.detail.isNotEmpty ? material.detail : ''}',
                            ),
                            ListTextLabel(text: '${material.tone}'),
                            ListTextLabel(
                                text:
                                '${material.quantity.isNotEmpty ? material.quantity : ''}'),
                            ListTextLabel(
                              text:
                              '${post.price.isNotEmpty ? post.price : '가격 협의'}',
                            ),
                            ListTextLabel(
                              text:
                              '${post.paymentType == null ? '' : (post.paymentType! ? '선불' : '후불')}',
                            ),
                          ],
                        ))
                            .toList(),
                      ),
                    SizedBox(height: 10),
                    Row(
                      children: [

                        const Spacer(),
                        Text(
                          formattedDate,
                          style: const TextStyle(
                              color: Colors.black, fontSize: 10),
                        ),
                        const SizedBox(width: 10),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
