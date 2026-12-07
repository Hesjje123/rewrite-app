import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// 登录页：手机号 + 验证码（原包 auth 模块的子集）
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _phoneCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();
  bool _loading = false;
  int _countdown = 0;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _codeCtrl.dispose();
    super.dispose();
  }

  void _sendCode() {
    if (_phoneCtrl.text.length != 11) {
      ToastUtil.show('请输入正确的手机号');
      return;
    }
    setState(() => _countdown = 60);
    // 原包：/captcha/get + captcha_service（滑块校验）
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) setState(() => _countdown = 0);
    });
  }

  Future<void> _login() async {
    setState(() => _loading = true);
    try {
      await ApiEndPoint.login(_phoneCtrl.text, _codeCtrl.text);
      Get.offAllNamed('/bottomNav');
    } catch (e) {
      ToastUtil.show(e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('登录')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: '手机号',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _codeCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: '验证码',
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: _countdown > 0 ? null : _sendCode,
                  child: Text(
                    _countdown > 0 ? '${_countdown}s' : '获取验证码',
                    style: TextStyle(
                      color: _countdown > 0
                          ? Colors.grey
                          : const Color(0xFF3370FF),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Obx(() => TextButton(
                  onPressed: _loading ? null : _login,
                  child: Text(_loading ? '登录中…' : '登录'),
                )),
          ],
        ),
      ),
    );
  }
}

class ToastUtil {
  static void show(String msg) {
    Get.snackbar('提示', msg,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2));
  }
}
