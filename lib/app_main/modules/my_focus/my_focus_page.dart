import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 关注列表页（原包 myFocus：好友/关注 子集）。
/// 服务端关注关系接口未在 ApiEndPoint 登记，先本地占位数据，重建时按原包接入。
class MyFocusPage extends StatefulWidget {
  const MyFocusPage({super.key});

  @override
  State<MyFocusPage> createState() => _MyFocusPageState();
}

class _MyFocusPageState extends State<MyFocusPage> {
  late final List<Map<String, dynamic>> _users = [
    {'nickname': '阿岚', 'bio': '写字的人 · 杭州', 'mutual': true},
    {'nickname': '小满', 'bio': '摄影爱好者', 'mutual': false},
    {'nickname': '山丘', 'bio': '学生 / 熬夜冠军', 'mutual': true},
    {'nickname': '青苔', 'bio': '没什么简介', 'mutual': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('我的关注')),
      body: _users.isEmpty
          ? const Center(
              child: Text('还没有关注的人',
                  style: TextStyle(color: Colors.grey)))
          : ListView.separated(
              itemCount: _users.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final u = _users[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Color(0xFFE0E0E0),
                    child: Text((u['nickname'] ?? '?')[0],
                        style: const TextStyle(fontSize: 16)),
                  ),
                  title: Row(
                    children: [
                      Text(u['nickname'] as String),
                      if (u['mutual'] == true) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                            color: Color(0xFFE8F5E9),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text('互相关注',
                              style: TextStyle(
                                  fontSize: 10, color: Colors.green)),
                        ),
                      ],
                    ],
                  ),
                  subtitle: Text(u['bio'] as String? ?? '',
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  trailing: TextButton(
                    onPressed: () => _unfollow(index),
                    child: const Text('已关注'),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.snackbar('提示', '找人页按原包重建后接入'),
        child: const Icon(Icons.person_add),
      ),
    );
  }

  // 本地占位取关；接入服务端后改为调接口再刷新
  void _unfollow(int index) {
    setState(() => _users.removeAt(index));
  }
}
