import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 交易历史页（原包 ai_trade_history 的只读重建）：
/// 只展示创作相关记录，历史数据以本地缓存为准。
class AiTradeHistoryPage extends StatefulWidget {
  const AiTradeHistoryPage({super.key});

  @override
  State<AiTradeHistoryPage> createState() => _AiTradeHistoryPageState();
}

class _AiTradeHistoryPageState extends State<AiTradeHistoryPage> {
  static const _tradeHistory = [
    {'id': 't1', 'title': '作品生成', 'detail': '春日碎花裙 · 换装', 'amount': 0, 'time': '2026-12-05 14:22', 'status': 1},
    {'id': 't2', 'title': '模板使用', 'detail': '动漫模板 · 人脸', 'amount': 0, 'time': '2026-12-06 09:15', 'status': 1},
    {'id': 't3', 'title': '自定义创作', 'detail': '海边日落短片 · 视频', 'amount': 0, 'time': '2026-12-07 21:50', 'status': 0},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('交易历史')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _tradeHistory.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final t = _tradeHistory[i];
          final done = t['status'] == 1;
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor:
                    const Color(0xFF3370FF).withOpacity(0.12),
                child: const Icon(Icons.receipt_long_outlined,
                    color: Color(0xFF3370FF)),
              ),
              title: Text(t['title'] as String),
              subtitle: Text(
                  '${t['detail']} · ${t['time']}'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    t['amount'] == 0 ? '免费' : '${t['amount']}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(done ? '已完成' : '处理中',
                      style: TextStyle(
                          fontSize: 12,
                          color: done ? Colors.green : Colors.orange)),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Text(
            '当前版本仅展示创作相关记录',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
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
