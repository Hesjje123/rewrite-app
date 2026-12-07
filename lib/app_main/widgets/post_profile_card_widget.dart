import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';
import 'avatar_widget.dart';

/// 个人资料卡（对应原包 widgets/post_profile_card_widget）
/// 头部信息 + 数据统计行。
/// data: {avatar, nickname, desc, postCount / postNum, likeCount, followCount}
class PostProfileCardWidget extends StatelessWidget {
  final Map<String, dynamic>? data;
  final VoidCallback? onTap;
  final VoidCallback? onFollow;
  final bool following;

  const PostProfileCardWidget({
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
    final postCount = d['postCount'] ?? d['postNum'] ?? 0;
    final likeCount = d['likeCount'] ?? 0;
    final followCount = d['followCount'] ?? d['followerCount'] ?? 0;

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AvatarWidget(data: d, size: AppDimen.avatarXL),
                  const SizedBox(width: AppDimen.spacingM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                nickname,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.textPrimary,
                                ),
                              ),
                            ),
                            if (onFollow != null) ...[
                              const SizedBox(width: AppDimen.spacingS),
                              _FollowButton(
                                following: following,
                                onTap: onFollow!,
                              ),
                            ],
                          ],
                        ),
                        if (desc.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            desc,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColor.textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 1),
              const SizedBox(height: AppDimen.spacingS),
              Row(
                children: [
                  _Stat('帖子', '$postCount'),
                  _Stat('获赞', '$likeCount'),
                  _Stat('关注', '$followCount'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;

  const _Stat(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColor.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: AppColor.textHint),
          ),
        ],
      ),
    );
  }
}

class _FollowButton extends StatelessWidget {
  final bool following;
  final VoidCallback onTap;

  const _FollowButton({required this.following, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimen.spacingM,
          vertical: AppDimen.spacingS,
        ),
        decoration: BoxDecoration(
          color: following ? Colors.transparent : AppColor.primary,
          borderRadius: BorderRadius.circular(AppDimen.radiusM),
          border: following
              ? Border.all(color: AppColor.divider)
              : Border.none,
        ),
        child: Text(
          following ? '已关注' : '关注',
          style: TextStyle(
            color: following ? AppColor.textSecondary : AppColor.textInverse,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
