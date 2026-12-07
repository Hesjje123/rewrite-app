import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// 贴纸/模板页（原包 ai_stencil_one）：类别 + 贴纸网格，点按预览套用。
class AiStencilPage extends StatefulWidget {
  const AiStencilPage({super.key});

  @override
  State<AiStencilPage> createState() => _AiStencilPageState();
}

class _AiStencilPageState extends State<AiStencilPage> {
  List<dynamic> _categories = [];
  List<dynamic> _stickers = [];
  int _catIndex = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final res = await ApiEndPoint.aiCategoryList();
      _categories = (res['list'] as List?) ?? [];
      _stickers = (_categories.isNotEmpty ? _categories[0]['stickers'] : null) as List? ?? [];
    } catch (e) {
      ToastUtil.show('贴纸加载失败：$e');
      _stickers = _sampleStickers;
    }
    if (mounted) setState(() => _loading = false);
  }

  void _switchCat(int i) {
    setState(() {
      _catIndex = i;
      _stickers = (_categories[i]['stickers'] as List?) ?? _sampleStickers;
    });
  }

  Future<void> _apply(dynamic sticker) async {
    try {
      await ApiEndPoint.aiWorksRecord({
        'type': 'stencil',
        'categoryId': _categories[_catIndex]['id'],
        'stickerId': sticker['id'] ?? '',
      });
      ToastUtil.show('已套用「${sticker['name'] ?? '贴纸'}」');
    } catch (e) {
      ToastUtil.show('套用失败：$e');
    }
  }

  static const _sampleStickers = [
    {'id': 's1', 'name': '爱心'},
    {'id': 's2', 'name': '星星'},
    {'id': 's3', 'name': '皇冠'},
    {'id': 's4', 'name': '彩虹'},
    {'id': 's5', 'name': '花朵'},
    {'id': 's6', 'name': '月亮'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI 贴纸')),
      body: Column(
        children: [
          // 类别横向条
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final active = i == _catIndex;
                return ChoiceChip(
                  label: Text((_categories[i]['name'] ?? '类别').toString()),
                  selected: active,
                  onSelected: (_) => _switchCat(i),
                );
              },
            ),
          ),
          const Divider(height: 1),
          // 贴纸网格
          Expanded(
            child: !_loading && _stickers.isEmpty
                ? const Center(child: Text('该类别暂无贴纸'))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.9,
                    ),
                    itemCount: _stickers.length,
                    itemBuilder: (context, i) {
                      final s = _stickers[i];
                      return Card(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => _apply(s),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.sticky_note_2,
                                  size: 40, color: Color(0xFF3370FF)),
                              const SizedBox(height: 8),
                              Text((s['name'] ?? '贴纸').toString(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class ToastUtil {
  static void show(String msg) {
    Get.snackbar('提示', msg,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2));
  }
}
