import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../DTO/information_response.dart';
import '../../Util/information_api.dart';
import '../InformationBoard/information_list_items.dart';
import 'appbar.dart';

class CustomBody extends StatefulWidget {
  final VoidCallback refreshNotifier; // 외부로부터 새로고침 이벤트를 받기 위한 콜백 함수
  const CustomBody({Key? key, required this.refreshNotifier}) : super(key: key);

  @override
  _CustomBodyState createState() => _CustomBodyState();
}

class _CustomBodyState extends State<CustomBody> {
  final List<InformationResponse> _posts = [];
  final ScrollController _scrollController = ScrollController();
  final InformationAPI _informationAPI = InformationAPI();
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage(); // FlutterSecureStorage 인스턴스 생성

  int _currentPage = 0;
  final int _pageSize = 20;
  bool _isLoading = false;
  bool _hasMore = true;

  String? _informationType;
  String? _title;
  String? _content;
  String? _regionOld;
  String? _regionNew;
  String? _category;
  String? _detail;

  @override
  void initState() {
    super.initState();
    _loadPosts();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
        _loadMorePosts();
      }
    });
  }

  Future<void> _loadPosts() async {
    setState(() {
      _isLoading = true;
    });
    try {
      List<InformationResponse> initialPosts = await _informationAPI.filter(
        _currentPage,
        _pageSize,
        informationType: _informationType,
        title: _title,
        content: _content,
        regionOld: _regionOld,
        regionNew: _regionNew,
        category: _category,
        detail: _detail,
      );
      setState(() {
        _posts.addAll(initialPosts);
        _currentPage++;
        _hasMore = initialPosts.length == _pageSize;
      });
    } catch (e) {
      print('게시물 로드 실패: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMorePosts() async {
    if (_isLoading || !_hasMore) return;

    setState(() {
      _isLoading = true;
    });
    try {
      List<InformationResponse> morePosts = await _informationAPI.filter(
        _currentPage,
        _pageSize,
        informationType: _informationType,
        title: _title,
        content: _content,
        regionOld: _regionOld,
        regionNew: _regionNew,
        category: _category,
        detail: _detail,
      );
      setState(() {
        _posts.addAll(morePosts);
        _currentPage++;
        _hasMore = morePosts.length == _pageSize;
      });
    } catch (e) {
      print('더 많은 게시물 로드 실패: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _refreshPosts() async {
    setState(() {
      _isLoading = true;
      _currentPage = 0;
      _posts.clear();
      _hasMore = true;
    });
    try {
      List<InformationResponse> refreshedPosts = await _informationAPI.filter(
        _currentPage,
        _pageSize,
        informationType: _informationType,
        title: _title,
        content: _content,
        regionOld: _regionOld,
        regionNew: _regionNew,
        category: _category,
        detail: _detail,
      );
      setState(() {
        _posts.addAll(refreshedPosts);
        _currentPage++;
        _hasMore = refreshedPosts.length == _pageSize;
      });
    } catch (e) {
      print('게시물 새로고침 실패: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _applyFilter() {
    setState(() {
      _currentPage = 0;
      _posts.clear();
      _hasMore = true;
    });
    _loadPosts();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              DropdownButtonFormField<String>(
                value: _informationType,
                onChanged: (value) {
                  setState(() {
                    _informationType = value;
                  });
                },
                decoration: InputDecoration(labelText: '상・하차지'),
                items: const [
                  DropdownMenuItem(value: 'true', child: Text('상차지')),
                  DropdownMenuItem(value: 'false', child: Text('하차지')),
                ],
              ),
              TextFormField(
                decoration: InputDecoration(labelText: '제목'),
                onChanged: (value) {
                  setState(() {
                    _title = value;
                  });
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: '내용'),
                onChanged: (value) {
                  setState(() {
                    _content = value;
                  });
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: '구주소'),
                onChanged: (value) {
                  setState(() {
                    _regionOld = value;
                  });
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: '신주소'),
                onChanged: (value) {
                  setState(() {
                    _regionNew = value;
                  });
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: '품목'),
                onChanged: (value) {
                  setState(() {
                    _category = value;
                  });
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: '세부사항'),
                onChanged: (value) {
                  setState(() {
                    _detail = value;
                  });
                },
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the drawer
                  _applyFilter();
                },
                child: Text('필터 적용'),
              ),
            ],
          ),
        ),
      ),

      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: _refreshPosts,
            child: ListView.builder(
              controller: _scrollController,
              itemCount: _posts.length + (_hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _posts.length) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else {
                  return PostListItem(post: _posts[index]);
                }
              },
            ),
          ),
          if (_isLoading && _posts.isEmpty)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],

      ),

    );
  }
}
