import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import 'app_color.dart';

/// 文本样式扩展：context.titleStyle / subtitleStyle / bodyStyle / captionStyle
extension AppTextStyles on BuildContext {
  /// 大标题（页头、昵称）
  TextStyle get titleStyle => const TextStyle(
        color: AppColor.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: AppDimen.lineHeightL,
      );

  /// 副标题（次级信息、说明）
  TextStyle get subtitleStyle => const TextStyle(
        color: AppColor.textSecondary,
        fontSize: 14,
        height: AppDimen.lineHeightM,
      );

  /// 正文
  TextStyle get bodyStyle => const TextStyle(
        color: AppColor.textPrimary,
        fontSize: 15,
        height: AppDimen.lineHeightM,
      );

  /// 辅助说明
  TextStyle get captionStyle => const TextStyle(
        color: AppColor.textHint,
        fontSize: 12,
        height: AppDimen.lineHeightS,
      );

  /// 按钮文字
  TextStyle get buttonTextStyle => const TextStyle(
        color: AppColor.textInverse,
        fontSize: 15,
        fontWeight: FontWeight.w600,
      );
}

/// 按钮扩展：context.primaryButton(...) 快捷构造
extension AppButtonStyles on BuildContext {
  /// 主按钮（全宽、圆角、primary 底色）
  Widget primaryButton({
    required String label,
    VoidCallback? onPressed,
    bool loading = false,
    double height = AppDimen.buttonHeight,
  }) {
    return SizedBox(
      height: height,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primary,
          disabledBackgroundColor: AppColor.textHint,
          foregroundColor: AppColor.textInverse,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimen.radiusM),
          ),
        ),
        child: loading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColor.textInverse,
                ),
              )
            : Text(label, style: buttonTextStyle),
      ),
    );
  }

  /// 次按钮（描边）
  Widget outlineButton({
    required String label,
    VoidCallback? onPressed,
    double height = AppDimen.buttonHeight,
  }) {
    return SizedBox(
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColor.primary,
          side: const BorderSide(color: AppColor.primary),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimen.radiusM),
          ),
        ),
        child: Text(label, style: const TextStyle(fontSize: 15)),
      ),
    );
  }

  /// 文字按钮（弱强调）
  Widget textButton({
    required String label,
    VoidCallback? onPressed,
    Color? color,
  }) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color ?? AppColor.primary,
        elevation: 0,
      ),
      child: Text(label, style: const TextStyle(fontSize: 14)),
    );
  }
}
