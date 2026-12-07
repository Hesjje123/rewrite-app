import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 应用锁开关页（原包 mine_lock_switch）。
/// 开关状态用 shared_preferences 本地持久化（pubspec 已声明该依赖）。
class MineLockSwitchPage extends StatefulWidget {
  const MineLockSwitchPage({super.key});

  @override
  State<MineLockSwitchPage> createState() => _MineLockSwitchPageState();
}

class _MineLockSwitchPageState extends State<MineLockSwitchPage> {
  static const _key = 'app_lock_enabled';
  bool _enabled = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (mounted) {
        setState(() {
          _enabled = prefs.getBool(_key) ?? false;
          _loading = false;
        });
      }
    } catch (e) {
      // 读偏好失败不该崩，按未开启处理
      if (mounted) {
        setState(() {
          _enabled = false;
          _loading = false;
        });
      }
      Get.snackbar('提示', '读取设置失败：$e');
    }
  }

  Future<void> _toggle(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_key, value);
      if (mounted) setState(() => _enabled = value);
    } catch (e) {
      Get.snackbar('提示', '保存失败：$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('应用锁')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              children: [
                const SizedBox(height: 12),
                SwitchListTile(
                  secondary: const Icon(Icons.lock_outline),
                  title: const Text('开启应用锁'),
                  subtitle: const Text('打开 App 时需要输入 PIN'),
                  value: _enabled,
                  onChanged: _toggle,
                ),
                ListTile(
                  leading: const Icon(Icons.pin_outlined),
                  title: const Text('修改 PIN'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Get.toNamed('/mineLockScreen'),
                ),
                const SizedBox(height: 24),
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'PIN 保存在本机（shared_preferences，不上传服务端）。'
                    '正式版建议改用安全存储（如 flutter_secure_storage）并加 PIN 设置页。',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
              ],
            ),
    );
  }
}
