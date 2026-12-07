import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';
import 'ai_center_page.dart';

/// AI 板块（独立底部导航：原包 ai_bottom_nav_page）
class AiBottomNavPage extends StatefulWidget {
  const AiBottomNavPage({super.key});

  @override
  State<AiBottomNavPage> createState() => _AiBottomNavPageState();
}

class _AiBottomNavPageState extends State<AiBottomNavPage> {
  int _i = 0;

  static const _tabs = <Widget>[
    AiCenterPage(),
    Center(child: Text('换装页：按原包 ai_clothes 重建')),
    Center(child: Text('人脸页：按原包 ai_face 重建')),
    Center(child: Text('贴纸/模板页：按原包 ai_stencil_one 重建')),
    Center(child: Text('视频生成页：按原包 ai_video 重建')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _i, children: _tabs),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _i,
        onDestinationSelected: (i) => setState(() => _i = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: '中心'),
          NavigationDestination(icon: Icon(Icons.checkroom_outlined), selectedIcon: Icon(Icons.checkroom), label: '换装'),
          NavigationDestination(icon: Icon(Icons.face_retouching_natural_outlined), selectedIcon: Icon(Icons.face_retouching_natural), label: '人脸'),
          NavigationDestination(icon: Icon(Icons.sticky_note_2_outlined), selectedIcon: Icon(Icons.sticky_note_2), label: '贴纸'),
          NavigationDestination(icon: Icon(Icons.movie_outlined), selectedIcon: Icon(Icons.movie), label: '视频'),
        ],
      ),
    );
  }
}

/// AI 中心页（原包 ai_center_controller/view）
class AiCenterPage extends StatefulWidget {
  const AiCenterPage({super.key});

  @override
  State<AiCenterPage> createState() => _AiCenterPageState();
}

class _AiCenterPageState extends State<AiCenterPage> {
  Map<String, dynamic>? _user;
  List<dynamic> _categories = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      _user = await ApiEndPoint.aiUserInfo();
      final res = await ApiEndPoint.aiCategoryList();
      _categories = (res['list'] as List?) ?? [];
    } catch (_) {}
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI 中心')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 作品记录卡（原包 ai_works_record）
          const Card(
            child: ListTile(
              leading: Icon(Icons.history),
              title: Text('我的创作记录'),
              subtitle: Text('按原包 ai_trade_history + works_record 重建'),
            ),
          ),
          const SizedBox(height: 8),
          // 类别入口（原包 ai/picture/category/list）
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final c in _categories)
                ActionChip(label: Text(c['name'] ?? '类别')),
            ],
          ),
          const SizedBox(height: 24),
          const Text('玩法入口：原包 /ai/picture/template/list、/ai/picture/customizeFaceApply 等，重建时按 ai_repository 接入'),
        ],
      ),
    );
  }
}
