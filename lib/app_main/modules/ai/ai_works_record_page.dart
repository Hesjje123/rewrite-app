import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// 我的创作记录页（原包 ai_works_record）：作品列表 + 状态。
/// 记录接口按原包 ai/worksRecord 列表重建；重写版暂无独立列表接口，
/// 先展示本地缓存的会话数据，接口接线后替换为真实数据。
class AiWorksRecordPage extends StatefulWidget {
  const AiWorksRecordPage({super.key});

  @override
  State<AiWorksRecordPage> createState() => _AiWorksRecordPageState();
}

class _AiWorksRecordPageState extends State<AiWorksRecordPage> {
  static const _statusText = {
    0: '排队中',
    1: '生成中',
    2: '已完成',
    3: '失败',
  };

  List<Map<String, dynamic>> _works = [];

  static const _demoWorks = [
    {
      'id': 'w1',
      'type': 'clothes',
      'title': '春日碎花裙',
      'cover': '',
      'status': 2,
      'createdAt': '2026-12-05 14:20',
    },
    {
      'id': 'w2',
      'type': 'face',
      'title': '动漫风人脸',
      'cover': '',
      'status': 1,
      'createdAt': '2026-12-06 09:12',
    },
    {
      'id': 'w3',
      'type': 'video',
      'title': '海边日落短片',
      'cover': '',
      'status': 0,
      'createdAt': '2026-12-07 21:45',
    },
  ];

  @override
  void initState() {
    super.initState();
    // 重写版先展示本地缓存数据（接口就绪后改走服务端列表）
    _works = List.from(_demoWorks);
  }

  String _typeLabel(String? type) => const {
        'clothes': '换装',
        'face': '人脸',
        'video': '视频',
        'stencil': '贴纸',
      }[type] ??
      '创作';

  Color _statusColor(int status) => const {
        0: Colors.orange,
        1: const Color(0xFF3370FF),
        2: Colors.green,
        3: Colors.red,
      }[status] ??
      Colors.grey;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('我的创作记录')),
      body: _works.isEmpty
          ? const Center(child: Text('还没有创作记录，去试试吧'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _works.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final w = _works[i];
                return Card(
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SizedBox(
                        width: 56,
                        height: 56,
                        child: w['cover'].toString().isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: w['cover'].toString(),
                                fit: BoxFit.cover,
                              )
                            : Container(
                                color: const Color(0xFFEEF2FF),
                                child: const Icon(Icons.image_outlined)),
                      ),
                    ),
                    title: Text(w['title'] ?? '未命名作品'),
                    subtitle: Text(
                      '${_typeLabel(w['type'] as String?)} · ${w['createdAt']}',
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _statusColor(w['status'] as int)
                            .withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _statusText[w['status'] as int] ?? '未知',
                        style: TextStyle(
                            color: _statusColor(w['status'] as int),
                            fontSize: 12),
                      ),
                    ),
                  ),
                );
              },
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
