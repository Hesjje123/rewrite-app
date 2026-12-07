import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../net/api_end_point.dart';

/// 人脸定制页（原包 ai_face）：上传人脸照片 + 风格选择，提交走 aiWorksRecord。
class AiFacePage extends StatefulWidget {
  const AiFacePage({super.key});

  @override
  State<AiFacePage> createState() => _AiFacePageState();
}

class _AiFacePageState extends State<AiFacePage> {
  static const _styles = ['原图风格', '动漫风格', '写实风格', '可爱风格'];
  final _selectedStyle = <int>{0};
  XFile? _face;

  Future<void> _pickFace() async {
    try {
      final picker = ImagePicker();
      final file = await picker.pickImage(source: ImageSource.gallery);
      if (file == null) return;
      setState(() => _face = file);
    } catch (e) {
      ToastUtil.show('照片选择失败：$e');
    }
  }

  Future<void> _submit() async {
    if (_face == null) {
      ToastUtil.show('请先上传一张人脸照片');
      return;
    }
    setState(() => _loading = true);
    try {
      await ApiEndPoint.aiWorksRecord({
        'type': 'face',
        'style': _styles[_selectedStyle.first],
        'imagePath': _face!.path,
      });
      ToastUtil.show('人脸定制提交成功');
      setState(() => _face = null);
    } catch (e) {
      ToastUtil.show('提交失败：$e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI 人脸定制')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 人脸照片上传区
            GestureDetector(
              onTap: _pickFace,
              child: Container(
                height: 220,
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF2FF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF3370FF), width: 1),
                ),
                child: _face == null
                    ? const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.face_retouching_natural, size: 48),
                          SizedBox(height: 8),
                          Text('点击上传人脸照片'),
                        ],
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(11),
                        child: Image.file(File(_face!.path),
                            fit: BoxFit.cover),
                      ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('选择风格',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (var i = 0; i < _styles.length; i++)
                  ChoiceChip(
                    label: Text(_styles[i]),
                    selected: _selectedStyle.contains(i),
                    onSelected: (_) => setState(() {
                      if (_selectedStyle.contains(i)) {
                        _selectedStyle.remove(i);
                      } else {
                        _selectedStyle
                          ..clear()
                          ..add(i);
                      }
                    }),
                  ),
              ],
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: _loading ? null : _submit,
              child: Text(_loading ? '提交中…' : '开始定制'),
            ),
          ],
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
