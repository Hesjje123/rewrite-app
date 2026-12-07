import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';
import 'custom_text_field.dart';

/// 评论输入栏（对应原包 widgets/comment_input_bar）
/// 底部固定栏：表情入口 + 输入框 + 发送按钮
class CommentInputBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSend;
  final VoidCallback? onFocusChanged;
  final bool enabled;
  final String sendText;

  const CommentInputBar({
    super.key,
    required this.controller,
    this.onChanged,
    this.onSend,
    this.onFocusChanged,
    this.enabled = true,
    this.sendText = '发送',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimen.spacingL,
        vertical: AppDimen.spacingS,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        border: Border(top: BorderSide(color: AppColor.divider)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.sentiment_satisfied_outlined,
                size: AppDimen.iconL),
            onPressed: onFocusChanged,
          ),
          const SizedBox(width: AppDimen.spacingS),
          Expanded(
            child: CustomTextField(
              controller: controller,
              hint: '说点什么…',
              enabled: enabled,
              onChanged: onChanged,
              onSubmitted: () {
                if (enabled) _submit();
              },
              prefixIcon: null,
              suffixIcon: null,
            ),
          ),
          const SizedBox(width: AppDimen.spacingS),
          GestureDetector(
            onTap: enabled ? _submit : null,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimen.spacingL,
                vertical: AppDimen.spacingS,
              ),
              decoration: BoxDecoration(
                color: AppColor.primary,
                borderRadius: BorderRadius.circular(AppDimen.radiusM),
              ),
              child: Text(
                sendText,
                style: const TextStyle(
                  color: AppColor.textInverse,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _submit() {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    controller.clear();
    onSend?.call();
  }
}
