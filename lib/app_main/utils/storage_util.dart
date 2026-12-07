import 'package:shared_preferences/shared_preferences.dart';

/// 本地存储工具（对应原包 utils/storage_util）
/// 负责 token 读写与少量通用 KV。
/// 使用前请先 await StorageUtil.init()（建议在 main 中完成）。
class StorageUtil {
  StorageUtil._();

  static const String _tokenKey = 'auth_token';

  static SharedPreferences? _prefs;

  /// 初始化（在 main 中调用一次）
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get _instance {
    final prefs = _prefs;
    if (prefs == null) {
      throw StateError('StorageUtil 未初始化：请先 await StorageUtil.init()');
    }
    return prefs;
  }

  // ---- token ----

  /// 读取 token（未登录 / 未初始化返回 null）
  static String? get token => _instance.getString(_tokenKey);

  /// 写入 token（登录成功 / 刷新令牌后调用）
  static Future<bool> setToken(String token) =>
      _instance.setString(_tokenKey, token);

  /// 清除 token（退出登录）
  static Future<bool> clearToken() => _instance.remove(_tokenKey);

  /// 本地是否已登录
  static bool get isLoggedIn => token != null && token!.isNotEmpty;

  // ---- 通用 KV ----

  static String? getString(String key) => _instance.getString(key);

  static Future<bool> setString(String key, String value) =>
      _instance.setString(key, value);

  static bool? getBool(String key) => _instance.getBool(key);

  static Future<bool> setBool(String key, bool value) =>
      _instance.setBool(key, value);

  static int? getInt(String key) => _instance.getInt(key);

  static Future<bool> setInt(String key, int value) =>
      _instance.setInt(key, value);
}
