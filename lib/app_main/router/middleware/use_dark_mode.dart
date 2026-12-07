import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 路由中间件：跟随系统深浅色（原包 router/middleware/useDarkMode.dart）
class UseDarkMode extends GetMiddleware {
  @override
  void onStart(RouteSettings settings) {
    Get.changeThemeMode(
      WidgetsBinding.instance.platformDispatcher.platformBrightness ==
              Brightness.dark
          ? ThemeMode.dark
          : ThemeMode.light,
    );
  }
}
