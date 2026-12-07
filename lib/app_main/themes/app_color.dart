import 'package:flutter/material.dart';

/// 全局颜色常量（对应原包 themes/app_color）
class AppColor {
  AppColor._();

  // 主题色
  static const Color primary = Color(0xFF3E7BFA);
  static const Color primaryDark = Color(0xFF2B5FD9);
  static const Color primaryLight = Color(0xFFEAF1FF);

  // 背景与分割线
  static const Color background = Color(0xFFF7F8FA);
  static const Color card = Colors.white;
  static const Color divider = Color(0xFFECEEF2);

  // 文本
  static const Color textPrimary = Color(0xFF22252A);
  static const Color textSecondary = Color(0xFF8A9099);
  static const Color textHint = Color(0xFFB6BBC2);
  static const Color textInverse = Colors.white;

  // 状态色
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFFFB020);
  static const Color error = Color(0xFFF5484B);

  // 点赞红
  static const Color like = Color(0xFFFF5A5F);

  // 头像占位渐变
  static const List<Color> avatarGradient = [
    Color(0xFF5B7CFA),
    Color(0xFF8FA7FF),
  ];
}
