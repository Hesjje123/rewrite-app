import 'package:flutter/material.dart';
import '../themes/app_color.dart';

/// 空状态（对应原包 widgets/empty_widget）
/// data: {text / title, icon}
class EmptyWidget extends StatelessWidget {
  final String text;
  final IconData icon;
  final String? actionText;
  final VoidCallback? onAction;

  const EmptyWidget({
    super.key,
    this.text = '暂无数据',
    this.icon = Icons.inbox_outlined,
    this.actionText,
    this.onAction,
  });

  /// 直接从 data 构建（Map<String, dynamic>?）
  const EmptyWidget.fromData({
    super.key,
    Map<String, dynamic>? data,
    this.actionText,
    this.onAction,
  }) : text = (data?['text'] ?? data?['title'] ?? '暂无数据').toString(),
       icon = _iconOf(data?['icon']);

  static IconData _iconOf(dynamic v) {
    if (v is IconData) return v;
    if (v is String) {
      switch (v) {
        case 'search':
          return Icons.search_off;
        case 'network':
          return Icons.wifi_off;
        case 'comment':
          return Icons.chat_bubble_outline;
        default:
          return Icons.inbox_outlined;
      }
    }
    return Icons.inbox_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: AppColor.textHint),
            const SizedBox(height: 12),
            Text(text, style: const TextStyle(color: AppColor.textSecondary)),
            if (actionText != null && onAction != null) ...[
              const SizedBox(height: 16),
              TextButton(
                onPressed: onAction,
                child: Text(actionText!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
