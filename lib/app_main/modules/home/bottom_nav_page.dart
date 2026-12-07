import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/post_card_widget.dart';
import '../mine/mine_page.dart';
import '../videos/video_list_page.dart';
import '../community/post_detail_page.dart';

/// 底部导航壳（对应原包 bottomNav/ai_bottom_nav 四tab：帖子/视频/AI/我的）
class BottomNavPage extends StatefulWidget {
  const BottomNavPage({super.key});

  @override
  State<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage> {
  int _index = 0;

  static const _pages = <Widget>[
    _PostsTab(),
    const _VideosTab(),
    const AiTab(),
    const _MineTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.forum_outlined),
              selectedIcon: Icon(Icons.forum),
              label: '帖子'),
          NavigationDestination(
              icon: Icon(Icons.play_circle_outline),
              selectedIcon: Icon(Icons.play_circle),
              label: '视频'),
          NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome),
              label: 'AI'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: '我的'),
        ],
      ),
    );
  }
}

class _PostsTab extends StatelessWidget {
  const _PostsTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('社区'), actions: [
        IconButton(
          icon: const Icon(Icons.search),
          onPressed: () => Get.toNamed('/search'),
        ),
      ]),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed('/addPostGraphic'),
        child: const Icon(Icons.edit),
      ),
      body: FutureBuilder<dynamic>(
        future: _fetch(),
        builder: (_, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snap.data as List;
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (_, i) {
              final m = list[i] as Map<String, dynamic>;
              return PostCardWidget(
                data: m,
                onTap: () => Get.toNamed('/postDetail/${m['id']}'),
              );
            },
          );
        },
      ),
    );
  }

  Future<List<dynamic>> _fetch() async {
    // 原包走 home_repository + httpdns 选路；此处直连
    return [];
  }
}

class _VideosTab extends StatelessWidget {
  const _VideosTab();

  @override
  Widget build(BuildContext context) {
    return const VideoListPage();
  }
}

class AiTab extends StatelessWidget {
  const AiTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI 创作')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.auto_awesome, size: 48),
            const SizedBox(height: 12),
            const Text('AI 中心：换装 / 人脸 / 贴纸 / 模板'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Get.toNamed('/ai-bottom-nav'),
              child: const Text('进入 AI 创作'),
            ),
          ],
        ),
      ),
    );
  }
}

class _MineTab extends StatelessWidget {
  const _MineTab();

  @override
  Widget build(BuildContext context) {
    return const MinePage();
  }
}
