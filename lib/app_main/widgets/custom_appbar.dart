import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';

/// 通用 AppBar（对应原包 widgets/custom_appbar）
/// 支持标题、返回、右侧 actions、自定义底色
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leading;
  final bool showBack;
  final List<Widget> actions;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final VoidCallback? onBack;
  final bool transparent;

  const CustomAppBar({
    super.key,
    required this.title,
    this.leading,
    this.showBack = true,
    this.actions = const [],
    this.backgroundColor,
    this.foregroundColor,
    this.onBack,
    this.transparent = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      leading: leading ??
          (showBack
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                  onPressed: onBack ?? () => Navigator.maybePop(context),
                )
              : null),
      actions: actions,
      backgroundColor: transparent
          ? null
          : (backgroundColor ?? Theme.of(context).appBarTheme.backgroundColor),
      foregroundColor:
          foregroundColor ?? Theme.of(context).appBarTheme.foregroundColor,
      elevation: 0,
      centerTitle: true,
    );
  }
}
