import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// 帖子详情 + 评论（原包 community/postDetail 子集；付费解锁部分已删）
class PostDetailPage extends StatefulWidget {
  const PostDetailPage({super.key});

  @override
  State<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends State<PostDetailPage> {
  late String _id = Get.parameters['id'] ?? '';
  Map<String, dynamic>? _post;
  List<dynamic> _comments = [];
  final _commentCtrl = TextEditingController();
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      _post = await ApiEndPoint.postDetail(_id);
      _comments =
          await ApiEndPoint.postComments(_id) as List<dynamic>;
    } catch (e) {
      Get.snackbar('提示', e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _sendComment() async {
    if (_commentCtrl.text.isEmpty) return;
    try {
      await ApiEndPoint.addComment(
          _id, _commentCtrl.text);
      _commentCtrl.clear();
      _comments =
          await ApiEndPoint.postComments(_id) as List<dynamic>;
      setState(() {});
    } catch (e) {
      Get.snackbar('提示', e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('帖子')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      if (_post != null) ...[
                        Text(_post!['content'] ?? '', style: const TextStyle(fontSize: 16)),
                      ],
                      const Divider(),
                      Text('评论 ${_comments.length}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      ..._comments
                          .map((c) => ListTile(
                                leading: CircleAvatar(child: Text((c['nickname'] ?? '?')[0])),
                                title: Text(c['nickname'] ?? ''),
                                subtitle: Text(c['content'] ?? ''),
                              )),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _commentCtrl,
                          decoration: const InputDecoration(
                            hintText: '写评论…',
                            border: InputBorder.none,
                            filled: true,
                            fillColor: Color(0xFFEEEEEE),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: _sendComment,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
