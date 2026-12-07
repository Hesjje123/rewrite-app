import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../net/api_end_point.dart';

/// 换装页（原包 ai_clothes）：模板网格 + 自定义上传入口。
/// 类别来自 ApiEndPoint.aiCategoryList；提交创作走 ApiEndPoint.aiWorksRecord。
class AiClothesPage extends StatefulWidget {
  const AiClothesPage({super.key});

  @override
  State<AiClothesPage> createState() => _AiClothesPageState();
}

class _AiClothesPageState extends State<AiClothesPage> {
  List<dynamic> _categories = [];
  bool _loading = true;
  Map<String, dynamic>? _selected;
  XFile? _upload;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final res = await ApiEndPoint.aiCategoryList();
      _categories = (res['list'] as List?) ?? [];
    } catch (e) {
      ToastUtil.show('模板加载失败：$e');
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _pickUpload() async {
    try {
      final picker = ImagePicker();
      final file = await picker.pickImage(source: ImageSource.gallery);
      if (file == null) return;
      setState(() => _upload = file);
      if (_selected != null) _submit();
    } catch (e) {
      ToastUtil.show('图片选择失败：$e');
    }
  }

  Future<void> _submit() async {
    if (_selected == null) {
      ToastUtil.show('请先选择一个模板');
      return;
    }
    setState(() => _loading = true);
    try {
      await ApiEndPoint.aiWorksRecord({
        'type': 'clothes',
        'categoryId': _selected!['id'],
        'categoryName': _selected!['name'],
        'imagePath': _upload?.path ?? '',
      });
      ToastUtil.show('换装提交成功');
      setState(() => _upload = null);
    } catch (e) {
      ToastUtil.show('提交失败：$e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI 换装')),
      body: !_loading && _categories.isEmpty
          ? const Center(child: Text('暂无模板，请稍后再试'))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.82,
              ),
              itemCount: _categories.length,
              itemBuilder: (context, i) {
                final c = _categories[i];
                final selected = _selected?['id'] == c['id'];
                return Card(
                  color: selected
                      ? const Color(0xFF3370FF).withOpacity(0.15)
                      : null,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: selected ? const Color(0xFF3370FF) : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => setState(() => _selected = c as Map<String, dynamic>),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(10),
                            ),
                            child: c['cover'] != null
                                ? Image.network(c['cover'].toString(),
                                    fit: BoxFit.cover)
                                : Container(
                                    color: const Color(0xFFEEF2FF),
                                    child: const Center(
                                      child: Icon(Icons.checkroom,
                                          size: 48),
                                    ),
                                  ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            (c['name'] ?? '模板').toString(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pickUpload,
                  icon: const Icon(Icons.upload_outlined),
                  label: const Text('自定义上传'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _loading ? null : _submit,
                  icon: const Icon(Icons.auto_awesome),
                  label: Text(_loading ? '提交中…' : '一键换装'),
                ),
              ),
            ],
          ),
        ),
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
