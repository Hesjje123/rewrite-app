import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// 自定义创作页（原包 ai_custom）：表单 + 类别选择，提交走 aiWorksRecord。
class AiCustomPage extends StatefulWidget {
  const AiCustomPage({super.key});

  @override
  State<AiCustomPage> createState() => _AiCustomPageState();
}

class _AiCustomPageState extends State<AiCustomPage> {
  List<dynamic> _categories = [];
  int _selected = -1;
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _tags = <String>[];
  bool _loading = true;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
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

  void _toggleTag(String tag) {
    setState(() {
      if (_tags.contains(tag)) {
        _tags.remove(tag);
      } else {
        _tags.add(tag);
      }
    });
  }

  Future<void> _submit() async {
    if (_selected < 0 || _categories.isEmpty) {
      ToastUtil.show('请选择创作类别');
      return;
    }
    if (_titleCtrl.text.trim().isEmpty) {
      ToastUtil.show('请填写作品标题');
      return;
    }
    if (_descCtrl.text.trim().isEmpty) {
      ToastUtil.show('请填写创作说明');
      return;
    }
    setState(() => _submitting = true);
    try {
      await ApiEndPoint.aiWorksRecord({
        'type': 'custom',
        'categoryId': _categories[_selected]['id'],
        'categoryName': _categories[_selected]['name'],
        'title': _titleCtrl.text.trim(),
        'description': _descCtrl.text.trim(),
        'tags': _tags,
      });
      ToastUtil.show('自定义创作提交成功');
      _titleCtrl.clear();
      _descCtrl.clear();
      setState(_tags.clear);
    } catch (e) {
      ToastUtil.show('提交失败：$e');
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('自定义创作')),
      body: !_loading && _categories.isEmpty
          ? const Center(child: Text('暂无可用类别，请稍后再试'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('创作类别',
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
                  controller: _titleCtrl,
                  decoration: const InputDecoration(
                    labelText: '作品标题',
                    hintText: '给作品起个名字',
                    prefixIcon: Icon(Icons.title),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _descCtrl,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    labelText: '创作说明',
                    hintText: '描述想要的画面与风格',
                    prefixIcon: Icon(Icons.edit_note),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('风格标签（可多选）',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final tag in const ['清新', '复古', '暗黑',
                        '高饱和', '极简', '梦幻'])
                      FilterChip(
                        label: Text(tag),
                        selected: _tags.contains(tag),
                        onSelected: (_) => _toggleTag(tag),
                      ),
                  ],
                ),
                const SizedBox(height: 28),
                ElevatedButton.icon(
                  onPressed: _submitting ? null : _submit,
                  icon: const Icon(Icons.send_outlined),
                  label: Text(_submitting ? '提交中…' : '提交创作'),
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
