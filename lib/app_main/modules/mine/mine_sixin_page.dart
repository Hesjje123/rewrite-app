import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'mine_sixin_list_page.dart';

/// 心事列表入口页（原包 mine_sixin：心事分类概览）。
/// 按类型进入具体心事列表；心事数据服务端暂无接口，当前用本地占位列表。
class MineSixinPage extends StatelessWidget {
  const MineSixinPage({super.key});

  static const _categories = [
    ('情绪记录', '今天的心情'),
    ('深夜碎碎念', '睡不着的那些话'),
    ('悄悄收藏', '不想被别人看到'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('我的心事')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '心事盒：只写给自己看，记录情绪和没说出口的话。',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 16),
          ..._categories.map((c) {
            final (title, desc) = c;
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: Icon(Icons.emoji_events_outlined, size: 30),
                title: Text(title),
                subtitle: Text(desc),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Get.to(MineSixinListPage(
                  categoryTitle: title,
                )),
              ),
            );
          }),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.add_circle_outline),
              title: const Text('记一条新心事'),
              subtitle: const Text('心事编辑页按原包重建后接入'),
              onTap: () => Get.snackbar('提示', '心事编辑页待重建'),
            ),
          ),
        ],
      ),
    );
  }
}
