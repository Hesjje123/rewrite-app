import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../net/api_end_point.dart';

/// 发帖页：图文（原包 community/add_post_graphic_page 子集）
class AddPostGraphicPage extends StatefulWidget {
  const AddPostGraphicPage({super.key});

  @override
  State<AddPostGraphicPage> createState() => _AddPostGraphicPageState();
}

class _AddPostGraphicPageState extends State<AddPostGraphicPage> {
  final _contentCtrl = TextEditingController();
  final _images = <String>[];
  bool _sending = false;

  Future<void> _pickImage() async {
    // 原包 image_picker_service + 上传 /upload/image
    // 重建时接入 upload 接口后填 fileId
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) setState(() => _images.add(file.path));
  }

  Future<void> _submit() async {
    if (_contentCtrl.text.trim().isEmpty) {
      Get.snackbar('提示', '写点什么吧');
      return;
    }
    setState(() => _sending = true);
    try {
      await ApiEndPoint.addPost({
        'content': _contentCtrl.text.trim(),
        'images': _images,
        // 重建时：按原包 addPost 接口字段补齐
      });
      Get.back();
    } catch (e) {
      Get.snackbar('提示', e.toString());
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('发帖'),
        actions: [
          TextButton(
            onPressed: _sending ? null : _submit,
            child: Text(_sending ? '发布中…' : '发布'),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 图片九宫格（复用原包 widgets/ad_goods_grid_view 的思想）
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final img in _images)
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(img,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Center(child: Icon(Icons.broken_image))),
                  ),
                ),
              if (_images.length < 9)
                GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(child: Icon(Icons.add_photo_alternate)),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _contentCtrl,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText: '分享你的想法…',
              border: InputBorder.none,
              filled: true,
              fillColor: Color(0xFFEEEEEE),
            ),
          ),
        ],
      ),
    );
  }
}
