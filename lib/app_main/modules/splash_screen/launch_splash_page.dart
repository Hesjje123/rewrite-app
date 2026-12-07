import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// 启动页：拉公告 → 本地登录态 → 跳首页或登录
class LaunchSplashPage extends StatefulWidget {
  const LaunchSplashPage({super.key});

  @override
  State<LaunchSplashPage> createState() => _LaunchSplashPageState();
}

class _LaunchSplashPageState extends State<LaunchSplashPage> {
  @override
  void initState() {
    super.initState();
    _go();
  }

  Future<void> _go() async {
    try {
      // 公告与配置（原包 splash_screen）
      await ApiEndPoint.fetchNotice();
    } catch (_) {}
    final token = 'stub'; // 原包走 shared_preferences；重建时接入真实 token
    Get.offAllNamed(token.isEmpty ? '/login' : '/bottomNav');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}
