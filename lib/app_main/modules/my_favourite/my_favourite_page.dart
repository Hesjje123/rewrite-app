import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// 收藏页（原包 my_favourite）：帖子 / 视频两个 Tab。
/// 结构简单：每个 Tab 拉第一页（ApiEndPoint.postList / videoList）+ 下拉刷新。
class MyFavouritePage extends StatefulWidget {
  const MyFavouritePage({super.key});

  @override
  State<MyFavouritePage> createState() => _MyFavouritePageState();
}

class _MyFavouritePageState extends State<MyFavouritePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl =
      TabController(length: 2, vsync: this);

  List<dynamic> _posts = [];
  List<dynamic> _videos = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final results = await Future.wait([
        ApiEndPoint.postList(1),
        ApiEndPoint.videoList(1),
      ]);
      if (mounted) {
        setState(() {
          _posts = results[0] as List<dynamic>;
          _videos = results[1] as List<dynamic>;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _posts = [];
          _videos = [];
        });
        Get.snackbar('提示', '收藏加载失败：$e');
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('我的收藏'),
        bottom: TabBar(
          controller: _tabCtrl,
          tabs: const [
            Tab(text: '帖子'),
            Tab(text: '视频'),
          ],
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: TabBarView(
                controller: _tabCtrl,
                children: [
                  _listView(
                    itemCount: _posts.length,
                    buildItem: (p) => ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Color(0xFFE0E0E0),
                        child: Text((p['nickname'] ?? '?')[0]),
                      ),
                      title: Text((p['content'] ?? p['desc'] ?? '')
                          .toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                      onTap: () => Get.toNamed('/postDetail/${p['id']}'),
                    ),
                  ),
                  _listView(
                    itemCount: _videos.length,
                    buildItem: (v) => ListTile(
                      leading: const Icon(Icons.play_circle_outline,
                          color: Colors.red),
                      title: Text((v['title'] ?? v['name'] ?? '视频')
                          .toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                      subtitle: Text(
                          (v['author'] ?? v['nickname'] ?? '')
                              .toString()),
                      onTap: () => Get.toNamed('/videoDetail/${v['id']}'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _listView({
    required int itemCount,
    required Widget Function(dynamic) buildItem,
  }) {
    if (_error != null && itemCount == 0) {
      return ListView(
        children: [
          const SizedBox(height: 120),
          Center(
              child: Text('加载失败，下拉重试',
                  style: TextStyle(color: Colors.grey))),
        ],
      );
    }
    if (itemCount == 0) {
      return ListView(
        children: const [
          SizedBox(height: 120),
          Center(
              child: Text('暂无收藏',
                  style: TextStyle(color: Colors.grey))),
        ],
      );
    }
    return ListView.separated(
      itemCount: itemCount,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) => buildItem(index),
    );
  }
}
