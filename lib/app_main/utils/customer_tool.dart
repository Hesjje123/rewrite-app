/// 通用小工具（对应原包 utils/customer_tool：时间格式化等）
class CustomerTool {
  CustomerTool._();

  /// 解析毫秒时间戳 / 秒级时间戳 / Date；非法输入返回 null
  static DateTime? parse(dynamic time) {
    if (time == null) return null;
    if (time is DateTime) return time;
    if (time is num) {
      // 10 位秒级按秒处理
      final ms = time.toInt();
      final millis = ms > 9999999999 ? ms : ms * 1000;
      return DateTime.fromMillisecondsSinceEpoch(millis);
    }
    final asNum = num.tryParse(time.toString());
    if (asNum == null) return null;
    final ms = asNum.toInt();
    final millis = ms > 9999999999 ? ms : ms * 1000;
    return DateTime.fromMillisecondsSinceEpoch(millis);
  }

  /// 格式化为 'yyyy-MM-dd HH:mm'；空输入返回 ''
  static String formatDateTime(dynamic time) {
    final dt = parse(time);
    if (dt == null) return '';
    String two(int v) => v.toString().padLeft(2, '0');
    return '${dt.year}-${two(dt.month)}-${two(dt.day)} '
        '${two(dt.hour)}:${two(dt.minute)}';
  }

  /// 相对时间：刚刚 / x分钟前 / x小时前 / x天前 / 具体日期
  static String formatRelativeTime(dynamic time) {
    final dt = parse(time);
    if (dt == null) return '';
    final now = DateTime.now();
    final diff = now.difference(dt);

    if (diff.isNegative) return '刚刚';
    if (diff.inSeconds < 60) return '刚刚';
    if (diff.inMinutes < 60) return '${diff.inMinutes}分钟前';
    if (diff.inHours < 24) return '${diff.inHours}小时前';
    if (diff.inDays < 3) return '${diff.inDays}天前';
    if (now.year == dt.year) {
      String two(int v) => v.toString().padLeft(2, '0');
      return '${two(dt.month)}-${two(dt.day)}';
    }
    return formatDateTime(dt);
  }

  /// 数量缩写：>=10000 显示 'x.x万'
  static String formatCount(dynamic count) {
    final n = count is num ? count.toInt() : int.tryParse('$count') ?? 0;
    if (n < 10000) return '$n';
    final wan = n / 10000;
    final s = wan >= 100 ? wan.round().toString() : wan.toStringAsFixed(1);
    return '${s}万';
  }

  /// 时长（秒）→ 'mm:ss'，超过一小时 'hh:mm:ss'
  static String formatDuration(dynamic seconds) {
    final s = seconds is num ? seconds.toInt() : int.tryParse('$seconds') ?? 0;
    if (s < 0) return '00:00';
    final h = s ~/ 3600;
    final m = (s % 3600) ~/ 60;
    final sec = s % 60;
    String two(int v) => v.toString().padLeft(2, '0');
    if (h > 0) return '${two(h)}:${two(m)}:${two(sec)}';
    return '${two(m)}:${two(sec)}';
  }
}
