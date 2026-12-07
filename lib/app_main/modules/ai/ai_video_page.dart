import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// AI 视频生成页（原包 ai_video）：类别列表 + 描述输入 + 提交创作按钮。
/// 提交调用 ApiEndPoint.aiWorksRecord。
class AiVideoPage extends StatefulWidget {
  const AiVideoPage({super.key});

  @override
  State<AiVideoPage> createState() => _AiVideoPageState();
}

class _AiVideoPageState extends State<AiVideoPage> {
  List<dynamic> _categories = [];
  int _selected = -1;
  final _descCtrl = TextEditingController();
  bool _loading = true;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final res = await ApiEndPoint.aiCategoryList();
      _categories = (res['list'] as List?) ?? [];
      if (_categories.isNotEmpty) _selected = 0;
    } catch (e) {
      ToastUtil.show('类别加载失败：$e');
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _submit() async {
    if (_selected < 0) {
      ToastUtil.show('请先选择一个视频类别');
      return;
    }
    final desc = _descCtrl.text.trim();
    if (desc.isEmpty) {
      ToastUtil.show('请填写创作描述');
      return;
    }
    setState(() => _submitting = true);
    try {
      await ApiEndPoint.aiWorksRecord({
        'type': 'video',
        'categoryId': _categories[_selected]['id'],
        'categoryName': _categories[_selected]['name'],
        'description': desc,
      });
      ToastUtil.show('视频创作已提交');
      _descCtrl.clear();
    } catch (e) {
      ToastUtil.show('提交失败：$e');
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI 视频生成')),
      body: !_loading && _categories.isEmpty
          ? const Center(child: Text('暂无可用类别，请稍后再试'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('选择类别',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (var i = 0; i < _categories.length; i++)
                      ChoiceChip(
                        label: Text(
                            (_categories[i]['name'] ?? '类别').toString()),
                        selected: i == _selected,
                        onSelected: (_) => setState(() => _selected = i),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _descCtrl,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: '创作描述',
                    hintText: '描述你想要的画面，例如：夕阳下的海边街道',
                    prefixIcon: Icon(Icons.edit_note),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: _submitting ? null : _submit,
                  icon: const Icon(Icons.send_outlined),
                  label: Text(_submitting ? '提交中…' : '提交创作'),
                ),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: const Text('小提示'),
                    subtitle: const Text('提交后可在「我的创作记录」里查看进度'),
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
