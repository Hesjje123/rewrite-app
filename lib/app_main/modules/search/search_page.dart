import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 搜索页骨架（原包 search 模块：热词 + 历史 + 结果页）
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: '搜索用户 / 帖子 / 视频',
            border: InputBorder.none,
          ),
          onSubmitted: (v) => Get.toNamed('/searchResult'),
        ),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.local_fire_department_outlined),
            title: Text('热搜'),
            subtitle: Text('hot_seach + search-history/hot-search'),
          ),
          ListTile(
            leading: Icon(Icons.history),
            title: Text('搜索历史'),
            subtitle: Text('search-history/list'),
          ),
        ],
      ),
    );
  }
}
