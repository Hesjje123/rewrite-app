import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/video_card_widget.dart';

/// 恐怖分类页（原包 horror 模块：恐怖/违规视频分类入口）
/// 接口按原包 fear_repository(/detection/vio/list) 对齐后接入。
class HorrorPage extends StatelessWidget {
  const HorrorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('恐怖')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.warning_amber, size: 48),
            const SizedBox(height: 8),
            const Text('分类页骨架'),
            const SizedBox(height: 8),
            const Text('按原包 horror/(8 文件) 重建：'
                '违规列表接口 /detection/vio/list、恐怖标签 /detection/vio-tag/list',
                style: TextStyle(color: Colors.grey, fontSize: 12),
                textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: const Text('刷新列表'),
            ),
          ],
        ),
      ),
    );
  }
}
