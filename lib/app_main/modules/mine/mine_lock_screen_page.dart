import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 应用锁页（原包 mine_lock_screen）：PIN 校验占位逻辑。
/// 思路：PIN 与开关状态都存 shared_preferences（key: app_pin，默认 '1234'），
/// 校验通过后回调 onUnlocked 关闭本页；之后正式版接系统生物识别。
class MineLockScreenPage extends StatefulWidget {
  const MineLockScreenPage({
    super.key,
    this.onUnlocked,
  });

  /// 校验通过回调（由调用方决定怎么关掉锁屏）
  final VoidCallback? onUnlocked;

  @override
  State<MineLockScreenPage> createState() => _MineLockScreenPageState();
}

class _MineLockScreenPageState extends State<MineLockScreenPage> {
  static const _pinKey = 'app_pin';
  String _pin = '1234'; // 占位默认 PIN
  String _entered = '';
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadPin();
  }

  // 读本地 PIN；读不到用默认值，正式版这里要改成强制首次设置 PIN。
  Future<void> _loadPin() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_pinKey);
      if (mounted && saved != null && saved.isNotEmpty) {
        setState(() => _pin = saved);
      }
    } catch (_) {
      // 读不到就用默认 PIN，不崩溃
    }
  }

  void _press(String d) {
    if (_entered.length >= 4) return;
    setState(() {
      _entered += d;
      _error = null;
    });
    if (_entered.length == 4) _verify();
  }

  Future<void> _verify() async {
    if (_entered == _pin) {
      // 校验通过：清错误并回调
      setState(() => _entered = '');
      widget.onUnlocked?.call();
    } else {
      setState(() {
        _error = 'PIN 不正确，请重试';
        _entered = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('输入 PIN')),
      body: Column(
        children: [
          const Spacer(),
          // 4 个 PIN 输入框
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (i) {
              final filled = i < _entered.length;
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                width: 44,
                height: 52,
                decoration: BoxDecoration(
                  color: Color(0xFFF5F5F5),
                  border: Border.all(
                    color: _error != null ? Colors.red : Colors.grey,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: filled
                    ? const Icon(Icons.circle, size: 14, color: Colors.black87)
                    : null,
              );
            }),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!,
                style: const TextStyle(color: Colors.red, fontSize: 13)),
          ],
          const Spacer(),
          // 数字键盘
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                for (final row in [
                  ['1', '2', '3'],
                  ['4', '5', '6'],
                  ['7', '8', '9'],
                ])
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: row
                          .map((d) => Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 6),
                                  child: Material(
                                    color: Color(0xFFF5F5F5),
                                    borderRadius: BorderRadius.circular(10),
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () => _press(d),
                                      child: Container(
                                        height: 56,
                                        alignment: Alignment.center,
                                        child: Text(d, style: const TextStyle(fontSize: 22)),
                                      ),
                                    ),
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                  ),
                Row(
                  children: [
                    const Expanded(child: SizedBox()),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Material(
                          color: Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => setState(() {
                              _entered = '';
                              _error = null;
                            }),
                            child: Container(
                              height: 56,
                              alignment: Alignment.center,
                              child: const Icon(Icons.backspace_outlined),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Material(
                          color: Color(0xFFE3F2FD),
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => _press('0'),
                            child: Container(
                              height: 56,
                              alignment: Alignment.center,
                              child: const Text('0', style: TextStyle(fontSize: 22)),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
