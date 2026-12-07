import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// 全部帖子列表页（原包 community/allPost 子集）。
/// 分页加载（ApiEndPoint.postList）+ 下拉刷新；接口异常只弹 snackbar，不崩溃。
class AllPostPage extends StatefulWidget {
  const AllPostPage({super.key});

  @override
  State<AllPostPage> createState() => _AllPostPageState();
}

class _AllPostPageState extends State<AllPostPage> {
  final List<dynamic> _posts = [];
  int _page = 1;
  bool _loading = false; // 是否正在加载下一页
  bool _refreshing = false; // 是否正在下拉刷新
  bool _hasMore = true;
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);
    _loadFirst();
  }

  @override
  void dispose() {
    _scrollCtrl.removeListener(_onScroll);
    _scrollCtrl.dispose();
    super.dispose();
  }

  // 滚动接近底部时自动加载下一页
  void _onScroll() {
    if (_scrollCtrl.position.pixels >=
            _scrollCtrl.position.maxScrollExtent - 120 &&
        !_loading &&
        _hasMore &&
        !_refreshing) {
      _loadMore();
    }
  }

  Future<void> _loadFirst() async {
    setState(() {
      _refreshing = true;
      _posts.clear();
      _page = 1;
      _hasMore = true;
    });
    try {
      final list = await ApiEndPoint.postList(1);
      setState(() {
        _posts.addAll(list);
        _hasMore = list.isNotEmpty;
      });
    } catch (e) {
      Get.snackbar('提示', e.toString());
    } finally {
      if (mounted) setState(() => _refreshing = false);
    }
  }

  Future<void> _loadMore() async {
    if (_loading) return;
    setState(() => _loading = true);
    try {
      final next = _page + 1;
      final list = await ApiEndPoint.postList(next);
      setState(() {
        _posts.addAll(list);
        _page = next;
        _hasMore = list.isNotEmpty;
      });
    } catch (e) {
      Get.snackbar('提示', '加载更多失败：$e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('全部帖子')),
      body: RefreshIndicator(
        onRefresh: _loadFirst,
        child: _posts.isEmpty && !_refreshing
            ? _emptyView()
            : ListView.builder(
                controller: _scrollCtrl,
                padding: const EdgeInsets.only(bottom: 32),
                itemCount: _posts.length + 1,
                itemBuilder: (context, index) {
                  if (index < _posts.length) {
                    final p = _posts[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Color(0xFFE0E0E0),
                          child: Text(
                              (p['nickname'] ?? '?')[0],
                              style: const TextStyle(fontSize: 14)),
                        ),
                        title: Text(p['nickname'] ?? '匿名'),
                        subtitle: Text(
                          (p['content'] ?? p['desc'] ?? '').toString(),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () => Get.toNamed('/postDetail/${p['id']}'),
                      ),
                    );
                  }
                  // 末位是加载更多占位
                  return _loading
                      ? const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : (!_hasMore
                          ? const Padding(
                              padding: EdgeInsets.all(16),
                              child: Center(
                                  child: Text('没有更多了',
                                      style: TextStyle(color: Colors.grey))),
                            )
                          : const SizedBox.shrink());
                },
              ),
      ),
    );
  }

  Widget _emptyView() {
    return ListView(
      children: const [
        SizedBox(height: 120),
        Center(child: Text('暂无帖子，下拉刷新试试', style: TextStyle(color: Colors.grey))),
      ],
    );
  }
}
