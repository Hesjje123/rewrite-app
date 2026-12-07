import 'package:flutter/material.dart';
import '../themes/app_color.dart';

/// 确认对话框（对应原包 utils/alert_util）
/// 返回 true 表示点击了确认按钮。
class AlertUtil {
  AlertUtil._();

  /// 确认对话框
  static Future<bool> confirm({
    required BuildContext context,
    String title = '提示',
    required String content,
    String confirmText = '确定',
    String cancelText = '取消',
    bool danger = false,
  }) async {
    final navigator = Navigator.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => navigator.pop(false),
            child: Text(cancelText),
          ),
          TextButton(
            onPressed: () => navigator.pop(true),
            child: Text(
              confirmText,
              style: TextStyle(
                color: danger ? AppColor.error : AppColor.primary,
              ),
            ),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  /// 单按钮提示框（仅确认）
  static Future<void> info({
    required BuildContext context,
    String title = '提示',
    required String content,
    String confirmText = '确定',
  }) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }
}
