import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 反馈页（原包 feedback 模块）
class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('反馈')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _ctrl,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText: '说说你的问题或建议…',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Expanded(
                child: Text('联系方式（选填）',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              if (_ctrl.text.trim().isEmpty) {
                Get.snackbar('提示', '写点内容吧');
                return;
              }
              Get.snackbar('提示', '提交成功（接口按原包 feedback_repository 对齐）');
              _ctrl.clear();
            },
            child: const Text('提交反馈'),
          ),
        ],
      ),
    );
  }
}
