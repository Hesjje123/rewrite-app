import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';

/// 列表底部加载组件（对应原包 widgets/custom_loading_footer_widget）
/// 用于分页加载更多 / 下拉刷新的 loading 尾部。
class CustomLoadingFooterWidget extends StatelessWidget {
  final String text;

  const CustomLoadingFooterWidget({
    super.key,
    this.text = '加载中…',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimen.buttonHeight,
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColor.primary,
            ),
          ),
          const SizedBox(width: AppDimen.spacingS),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: AppColor.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
