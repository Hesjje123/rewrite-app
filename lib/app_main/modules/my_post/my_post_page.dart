import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// 我的帖子页（原包 myPost / my-published 子集）。
/// ApiEndPoint 暂无 /myPost 接口：先拉 postList，再按当前用户昵称过滤出
/// 「我的帖子」占位展示；重建时在 ApiEndPoint 登记 myPost 接口后替换即可。
class MyPostPage extends StatefulWidget {
  const MyPostPage({super.key});

  @override
  State<MyPostPage> createState() => _MyPostPageState();
}

class _MyPostPageState extends State<MyPostPage> {
  List<dynamic> _posts = [];
  String _myName = '';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final list = await ApiEndPoint.postList(1);
      String? name;
      try {
        final info = await ApiEndPoint.userInfo();
        name = info['nickname']?.toString();
      } catch (_) {
        // 取不到昵称就不过滤，展示第一页全部
      }
      final mine = name == null || name.isEmpty
          ? list
          : list.where((p) => (p['nickname'] ?? p['author'] ?? '') == name).toList();
      if (mounted) {
        setState(() {
          _posts = mine;
          _myName = name ?? '';
          _loading = false;
        });
      }
    } catch (e) {
      Get.snackbar('提示', '帖子加载失败：$e');
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('我的帖子')),
      body: RefreshIndicator(
        onRefresh: _load,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _posts.isEmpty
                ? ListView(
                    children: [
                      const SizedBox(height: 140),
                      const Center(
                        child: Text('还没有发过帖子',
                            style: TextStyle(color: Colors.grey)),
                      ),
                    ],
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: _posts.length,
                    separatorBuilder: (_, __) => const Divider(height: 24),
                    itemBuilder: (context, index) {
                      final p = _posts[index];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '${p['likeCount'] ?? p['like_count'] ?? 0} 赞 · '
                                    '${(p['commentCount'] ?? 0)} 评论',
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.grey),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text((p['content'] ?? p['desc'] ?? '')
                                      .toString(),
                                  style: const TextStyle(fontSize: 15)),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  OutlinedButton(
                                    onPressed: () => Get.snackbar(
                                        '提示', '编辑页按原包重建后接入'),
                                    child: const Text('编辑'),
                                  ),
                                  const SizedBox(width: 8),
                                  OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.red),
                                    onPressed: () => Get.snackbar(
                                        '提示', '删除接口重建时接入'),
                                    child: const Text('删除'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
