import 'package:flutter/material.dart';
import '../themes/app_color.dart';

/// 加载中组件（对应原包 widgets/loading_widget）
/// 可单独显示旋转圈，也可带文字提示
class LoadingWidget extends StatelessWidget {
  final double size;
  final Color? color;
  final String? label;

  const LoadingWidget({
    super.key,
    this.size = 24,
    this.color,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final spin = SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator.adaptive(
        strokeWidth: 2,
        color: color ?? AppColor.primary,
      ),
    );
    if (label == null) return spin;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          spin,
          const SizedBox(height: 8),
          Text(
            label!,
            style: const TextStyle(color: AppColor.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
