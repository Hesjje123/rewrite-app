import 'package:flutter/material.dart';

/// 应用常量（对应原包 res/app_const）
class AppConst {
  AppConst._();

  /// 应用名（展示用，接口 host 见 configs/env.dart）
  static const String appName = '社区 App';

  /// 应用版本
  static const String appVersion = '1.0.0';

  /// 列表分页大小
  static const int pageSize = 20;

  /// 默认头像占位图
  static const String defaultAvatarUrl = '';

  /// 页面切换动画时长
  static const Duration pageTransition = Duration(milliseconds: 300);

  /// 列表加载节流时长（下拉刷新去抖）
  static const Duration refreshThrottle = Duration(seconds: 2);

  /// 支持邮箱（反馈入口）
  static const String supportEmail = 'support@example.com';

  /// 校验时间戳合法范围（毫秒）
  static const int maxValidTimestamp = 4102444800000; // 2100-01-01
}
