import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 我的页（原包 mine/ 模块骨架；钱包/会员入口已移除）
class MinePage extends StatelessWidget {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('我的')),
      body: ListView(
        children: [
          const ListTile(
            leading: Icon(Icons.person),
            title: Text('个人资料'),
            subtitle: Text('账号设置：改昵称 / mine_icon_name'),
            onTap: _goAccount,
          ),
          const ListTile(
            leading: Icon(Icons.lock_outline),
            title: Text('应用锁'),
            subtitle: Text('mine_lock_switch / mine_lock_screen'),
            onTap: _goLock,
          ),
          const ListTile(
            leading: Icon(Icons.notifications_outlined),
            title: Text('消息通知'),
            subtitle: Text('system_notification 模块'),
            onTap: _goInfo,
          ),
          const ListTile(
            leading: Icon(Icons.feedback_outlined),
            title: Text('反馈'),
            subtitle: Text('feedback 模块'),
            onTap: () => Get.toNamed('/feedback'),
          ),
          const ListTile(
            leading: Icon(Icons.privacy_tip_outlined),
            title: Text('隐私设置'),
            subtitle: Text('mine_privacy_set'),
            onTap: () => Get.toNamed('/minePrivacy'),
          ),
          const ListTile(
            leading: Icon(Icons.history),
            title: Text('浏览历史'),
            subtitle: Text('history_record'),
            onTap: () => Get.toNamed('/historyRecord'),
          ),
          const ListTile(
            leading: Icon(Icons.qr_code),
            title: Text('邀请'),
            subtitle: Text('invite 模块'),
            onTap: () => Get.toNamed('/invite'),
          ),
          const ListTile(
            leading: Icon(Icons.logout),
            title: Text('退出登录'),
            subtitle: Text('user/sign-out'),
            onTap: _goAccount,
          ),
        ],
      ),
    );
  }
}

void _goAccount() => Get.toNamed('/accountSetting');
void _goLock() => Get.toNamed('/mineLockSwitch');
void _goInfo() => Get.toNamed('/information');
