import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// 消息页（原包 information / system_notification 子集）。
/// 两个 Tab：
/// - 系统通知：ApiEndPoint.notificationList 真实加载 + 已读全部（readAllNotifications）
/// - 互动消息：点赞/评论等服务端互动接口未在 ApiEndPoint 登记，先本地占位，重建时接入。
class InformationPage extends StatefulWidget {
  const InformationPage({super.key});

  @override
  State<InformationPage> createState() => _InformationPageState();
}

class _InformationPageState extends State<InformationPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl =
      TabController(length: 2, vsync: this);
  List<dynamic> _notices = [];
  List<dynamic> _interactItems = [
    {'type': 'like', 'nickname': '阿岚', 'content': '赞了你的帖子「雨天随想」'},
    {'type': 'comment', 'nickname': '小满', 'content': '评论：写得真好，收藏了'},
    {'type': 'follow', 'nickname': '山丘', 'content': '关注了你'},
  ];
  bool _loading = true;
  bool _marking = false;

  @override
  void initState() {
    super.initState();
    _loadNotices();
  }

  Future<void> _loadNotices() async {
    setState(() => _loading = true);
    try {
      _notices = await ApiEndPoint.notificationList();
    } catch (e) {
      Get.snackbar('提示', '通知加载失败：$e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _readAll() async {
    setState(() => _marking = true);
    try {
      await ApiEndPoint.readAllNotifications();
      if (mounted) {
        setState(() => _notices = _notices.map((n) {
          n['unread'] = false;
          return n;
        }).toList());
        Get.snackbar('成功', '已全部标记为已读');
      }
    } catch (e) {
      Get.snackbar('提示', e.toString());
    } finally {
      if (mounted) setState(() => _marking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('消息'),
        bottom: TabBar(
          controller: _tabCtrl,
          tabs: const [
            Tab(text: '系统通知'),
            Tab(text: '互动消息'),
          ],
        ),
        actions: [
          _marking
              ? const Padding(
                  padding: EdgeInsets.all(12),
                  child: SizedBox(
                      width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)))
              : IconButton(
                  icon: const Icon(Icons.done_all),
                  tooltip: '全部已读',
                  onPressed: _readAll,
                ),
        ],
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          // 系统通知列表
          RefreshIndicator(
            onRefresh: _loadNotices,
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _notices.isEmpty
                    ? ListView(
                        children: const [
                          SizedBox(height: 120),
                          Center(
                              child: Text('暂无系统通知',
                                  style: TextStyle(color: Colors.grey))),
                        ],
                      )
                    : ListView.separated(
                        itemCount: _notices.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final n = _notices[index];
                          final unread =
                              n['unread'] == true || n['read'] == false;
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: unread ? Colors.red : Color(0xFFE0E0E0),
                              child: const Icon(Icons.campaign, size: 18),
                    ),
                            title: Text(n['title'] ?? '系统通知'),
                            subtitle: Text(
                              '${n['content'] ?? ''}'
                              '${n['createdAt'] != null ? '  ${n['createdAt']}' : ''}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: unread
                                ? const DecoratedBox(
                                    decoration: BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle),
                                    child: SizedBox(
                                        width: 8, height: 8))
                                : const SizedBox(width: 8),
                            isThreeLine: false,
                          );
                        },
                      ),
          ),
          // 互动消息（占位）
          ListView.separated(
            itemCount: _interactItems.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final it = _interactItems[index];
              final (icon, color) = switch (it['type']) {
                'like' => (Icons.favorite, Colors.red),
                'comment' => (Icons.chat_bubble_outline, Colors.blue),
                _ => (Icons.person_add, Colors.green),
              };
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: color.withOpacity(0.15),
                  child: Icon(icon, color: color, size: 20),
                ),
                title: Text(it['nickname'] as String),
                subtitle: Text(it['content'] as String,
                    maxLines: 2, overflow: TextOverflow.ellipsis),
              );
            },
          ),
        ],
      ),
    );
  }
}
