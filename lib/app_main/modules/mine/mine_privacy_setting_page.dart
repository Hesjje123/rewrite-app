import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 隐私设置页（原包 mine_privacy_set）。
/// 各项开关本地持久化（shared_preferences，pubspec 已声明）；
/// 服务端隐私接口未在 ApiEndPoint 登记，重建时按需补接口同步。
class MinePrivacySettingPage extends StatefulWidget {
  const MinePrivacySettingPage({super.key});

  @override
  State<MinePrivacySettingPage> createState() => _MinePrivacySettingPageState();
}

class _MinePrivacySettingPageState extends State<MinePrivacySettingPage> {
  static const _prefix = 'privacy_';
  final _settings = <String, bool>{
    '谁可以看我的帖子': false,
    '允许陌生人私信': true,
    '推荐给可能认识的人': true,
    '展示在线状态': false,
    '允许通过手机号搜到我': true,
  };
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final map = <String, bool>{};
      for (final key in _settings.keys) {
        map[key] = prefs.getBool('$_prefix$key') ?? _settings[key]!;
      }
      if (mounted) setState(() {_settings.addAll(map); _loading = false;});
    } catch (e) {
      Get.snackbar('提示', '读取失败：$e');
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggle(String key, bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('$_prefix$key', value);
      if (mounted) setState(() => _settings[key] = value);
    } catch (e) {
      Get.snackbar('提示', '保存失败：$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('隐私设置')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              children: [
                for (final entry in _settings.entries) ...[
                  SwitchListTile(
                    title: Text(entry.key),
                    subtitle: const Text('仅保存在本机'),
                    value: entry.value,
                    onChanged: (v) => _toggle(entry.key, v),
                  ),
                  const Divider(height: 1),
                ],
                const SizedBox(height: 24),
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    '以上开关先落本地；接服务端后在本页加「同步」接口'
                    '（ApiEndPoint 登记新接口，服务端同步路由）。',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
              ],
            ),
    );
  }
}
