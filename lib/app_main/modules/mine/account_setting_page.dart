import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_service.dart';
import '../../net/api_end_point.dart';

/// 账号设置页（原包 mine/accountSetting 子集）。
/// - 改昵称：调 ApiEndPoint.updateNickname（账号模块唯一可用写接口）
/// - 退出登录：ApiEndPoint 未提供 sign-out 接口，这里只做思路占位，见 _logout 注释。
class AccountSettingPage extends StatefulWidget {
  const AccountSettingPage({super.key});

  @override
  State<AccountSettingPage> createState() => _AccountSettingPageState();
}

class _AccountSettingPageState extends State<AccountSettingPage> {
  String _nickname = '';
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadNickname();
  }

  // 从缓存的用户昵称出发；登录态 token 由 ApiService 统一带，重建时按原包取 userInfo。
  Future<void> _loadNickname() async {
    try {
      final info = await ApiEndPoint.userInfo();
      if (mounted) setState(() => _nickname = info['nickname'] ?? '');
    } catch (e) {
      Get.snackbar('提示', '昵称加载失败：$e');
    }
  }

  Future<void> _editNickname() async {
    final ctrl = TextEditingController(text: _nickname);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('修改昵称'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          maxLength: 12,
          decoration: const InputDecoration(hintText: '请输入新昵称'),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () => Get.back(result: ctrl.text.trim()),
            child: const Text('保存'),
          ),
        ],
      ),
    );
    if (result == null || result.isEmpty || result == _nickname) return;

    setState(() => _saving = true);
    try {
      await ApiEndPoint.updateNickname(result);
      if (mounted) {
        setState(() => _nickname = result);
        Get.snackbar('成功', '昵称已更新');
      }
    } catch (e) {
      Get.snackbar('提示', e.toString());
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  // 退出登录思路（ApiEndPoint 当前无 sign-out 接口，仅注释说明）：
  // 1. 调服务端登出接口（重建时在 ApiEndPoint 登记 '/user/sign-out'，服务端同步路由）；
  // 2. 清掉本地登录态：Get.delete<ApiService>() 后重建，或清掉 token 缓存；
  // 3. Get.offAllNamed('/login') 清空页面栈回到登录页，避免返回键回到已登出页面。
  // 此处骨架先只做本地清理 + 跳登录，后续接服务端登出再补第 1 步。
  Future<void> _logout() async {
    final ok = await Get.defaultDialog<bool>(
      title: '退出登录',
      middleText: '确定要退出当前账号吗？',
      textConfirm: '退出',
      textCancel: '取消',
      onConfirm: () => Get.back(result: true),
    );
    if (ok != true) return;
    try {
      Get.delete<ApiService>(); // 丢弃带旧 token 的请求层
      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar('提示', '退出失败：$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('账号设置')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text('修改昵称'),
            subtitle: Text(_nickname.isEmpty ? '未设置' : _nickname),
            trailing: _saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.chevron_right),
            onTap: _saving ? null : _editNickname,
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.lock_outline),
            title: const Text('应用锁'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Get.toNamed('/mineLockSwitch'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('隐私设置'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Get.toNamed('/minePrivacySetting'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('退出登录', style: TextStyle(color: Colors.red)),
            onTap: _logout,
          ),
        ],
      ),
    );
  }
}
