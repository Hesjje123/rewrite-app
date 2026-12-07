import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 心事列表页（原包 mine_sixin_list）：按分类展示心事条目。
/// 心事数据服务端暂无接口（ApiEndPoint 未登记），先本地占位，重建时补接口接入。
class MineSixinListPage extends StatefulWidget {
  const MineSixinListPage({
    super.key,
    required this.categoryTitle,
  });

  final String categoryTitle;

  @override
  State<MineSixinListPage> createState() => _MineSixinListPageState();
}

class _MineSixinListPageState extends State<MineSixinListPage> {
  late final List<Map<String, dynamic>> _items = [
    {
      'content': '今天加班到很晚，一个人走回去的时候路灯特别亮。',
      'mood': '平静',
      'createdAt': '2026-12-07 23:40',
    },
    {
      'content': '把没说出口的道歉写在这里，希望明天天气好一点。',
      'mood': '遗憾',
      'createdAt': '2026-12-05 01:12',
    },
    {
      'content': '原来也会突然想家，想妈妈煮的那碗面。',
      'mood': '想念',
      'createdAt': '2026-12-01 22:05',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryTitle)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _items[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Color(0xFFE3F2FD),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(item['mood'] as String,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.blue)),
                      ),
                      const Spacer(),
                      Text(item['createdAt'] as String,
                          style: const TextStyle(
                              fontSize: 11, color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(item['content'] as String, style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        onPressed: () => _delete(index),
                        icon: const Icon(Icons.delete_outline, size: 16),
                        label: const Text('删除'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.snackbar('提示', '新增心事页按原包重建后接入'),
        child: const Icon(Icons.add),
      ),
    );
  }

  // 本地占位删除；接入服务端后改为调接口再刷新
  void _delete(int index) {
    setState(() => _items.removeAt(index));
  }
}
