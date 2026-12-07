import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';
import 'avatar_widget.dart';

/// 评论条目（对应原包 widgets/comment_widget）
/// data: {avatar, nickname, content, likeCount, time}
class CommentWidget extends StatelessWidget {
  final Map<String, dynamic>? data;
  final VoidCallback? onTap;
  final VoidCallback? onLike;

  const CommentWidget({
    super.key,
    this.data,
    this.onTap,
    this.onLike,
  });

  @override
  Widget build(BuildContext context) {
    final d = data ?? const <String, dynamic>{};
    final nickname = (d['nickname'] ?? '').toString();
    final content = (d['content'] ?? '').toString();
    final likeCount = d['likeCount'] ?? d['like_count'] ?? 0;
    final time = (d['time'] ?? '').toString();

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimen.spacingL,
          vertical: AppDimen.spacingM,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AvatarWidget(data: d, size: AppDimen.avatarS),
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
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            color: AppColor.textPrimary,
                          ),
                        ),
                      ),
                      if (time.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        Text(
                          time,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColor.textHint,
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (content.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      content,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColor.textPrimary,
                        height: 20,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (onLike != null)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: InkWell(
                  onTap: onLike,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.favorite_border,
                          size: AppDimen.iconS, color: AppColor.textSecondary),
                      const SizedBox(width: 4),
                      Text(
                        '$likeCount',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColor.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
