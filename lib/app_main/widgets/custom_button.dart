import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';

/// 按钮类型
enum CustomButtonType { primary, outline, text, danger }

/// 通用按钮（对应原包 widgets/custom_button）
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final CustomButtonType type;
  final bool loading;
  final IconData? icon;
  final double height;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = CustomButtonType.primary,
    this.loading = false,
    this.icon,
    this.height = AppDimen.buttonHeight,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null || loading;

    Widget child = loading
        ? const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColor.textInverse,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: AppDimen.iconS),
                const SizedBox(width: 6),
              ],
              Text(text),
            ],
          );

    switch (type) {
      case CustomButtonType.primary:
        return SizedBox(
          height: height,
          child: ElevatedButton(
            onPressed: disabled ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.primary,
              disabledBackgroundColor: AppColor.textHint,
              foregroundColor: AppColor.textInverse,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimen.radiusM),
              ),
            ),
            child: child,
          ),
        );
      case CustomButtonType.outline:
        return SizedBox(
          height: height,
          child: OutlinedButton(
            onPressed: disabled ? null : onPressed,
            style: OutlinedButton.styleFrom(
              foregroundColor: _foreground(),
              side: BorderSide(color: _foreground()),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimen.radiusM),
              ),
            ),
            child: child,
          ),
        );
      case CustomButtonType.text:
        return SizedBox(
          height: height,
          child: TextButton(
            onPressed: disabled ? null : onPressed,
            style: TextButton.styleFrom(
              foregroundColor: _foreground(),
              elevation: 0,
            ),
            child: child,
          ),
        );
      case CustomButtonType.danger:
        return SizedBox(
          height: height,
          child: ElevatedButton(
            onPressed: disabled ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.error,
              disabledBackgroundColor: AppColor.textHint,
              foregroundColor: AppColor.textInverse,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimen.radiusM),
              ),
            ),
            child: child,
          ),
        );
    }
  }

  Color _foreground() {
    switch (type) {
      case CustomButtonType.danger:
        return AppColor.error;
      default:
        return AppColor.primary;
    }
  }
}
