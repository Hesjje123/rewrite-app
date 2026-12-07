import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 轻提示（对应原包 utils/toast_util）
/// 使用 GetX 的全局 Snackbar 实现，无需 BuildContext。
class ToastUtil {
  ToastUtil._();

  /// 显示一条轻提示（底部浮现，约 2 秒）
  static void show(
    String msg, {
    Duration duration = const Duration(seconds: 2),
    Color? backgroundColor,
    Color? colorText,
  }) {
    Get.snackbar(
      msg,
      '',
      snackPosition: SnackPosition.BOTTOM,
      duration: duration,
      backgroundColor: backgroundColor ?? const Color(0xFF333333),
      colorText: colorText ?? Colors.white,
      margin: const EdgeInsets.all(12),
    );
  }

  /// 成功提示（绿色文案前缀）
  static void showSuccess(String msg) =>
      show('✓ $msg', colorText: const Color(0xFFB7F0C8));

  /// 失败提示（红色文案前缀）
  static void showError(String msg) =>
      show('✕ $msg', colorText: const Color(0xFFFFB3B6));
}
