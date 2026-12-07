import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';
import 'avatar_widget.dart';
import 'custom_button.dart';

/// 帖子作者卡片（对应原包 widgets/post_user_card_widget）
/// data: {avatar, nickname, desc / signature, fansCount / followerCount}
/// 点击卡片进入作者主页；右侧为关注按钮
class PostUserCardWidget extends StatelessWidget {
  final Map<String, dynamic>? data;
  final VoidCallback? onTap;
  final VoidCallback? onFollow;
  final bool following; // 已关注态

  const PostUserCardWidget({
    super.key,
    this.data,
    this.onTap,
    this.onFollow,
    this.following = false,
  });

  @override
  Widget build(BuildContext context) {
    final d = data ?? const <String, dynamic>{};
    final nickname = (d['nickname'] ?? '').toString();
    final desc = (d['desc'] ?? d['signature'] ?? '').toString();
    final fans = d['fansCount'] ?? d['followerCount'] ?? d['fans'] ?? 0;

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimen.spacingL,
        vertical: AppDimen.spacingS,
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimen.spacingL,
            vertical: AppDimen.spacingM,
          ),
          child: Row(
            children: [
              AvatarWidget(data: d, size: AppDimen.avatarL),
              const SizedBox(width: AppDimen.spacingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nickname,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textPrimary,
                      ),
                    ),
                    if (desc.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        desc,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColor.textSecondary,
                        ),
                      ),
                    ],
                    if (fans > 0) ...[
                      const SizedBox(height: 4),
                      Text(
                        '粉丝 $fans',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColor.textHint,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (onFollow != null)
                CustomButton(
                  text: following ? '已关注' : '关注',
                  type: following
                      ? CustomButtonType.text
                      : CustomButtonType.primary,
                  height: AppDimen.buttonHeightS,
                  onPressed: onFollow,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
