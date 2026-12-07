import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';

/// 头像组件（对应原包 widgets/avatar_widget）
/// data: {avatar / avatarUrl, nickname / name}
class AvatarWidget extends StatelessWidget {
  final Map<String, dynamic>? data;
  final double size;
  final VoidCallback? onTap;

  const AvatarWidget({
    super.key,
    this.data,
    this.size = AppDimen.avatarM,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final d = data ?? const <String, dynamic>{};
    final url = (d['avatar'] ?? d['avatarUrl'] ?? '').toString();
    final name = (d['nickname'] ?? d['name'] ?? '').toString();

    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: size / 2,
        backgroundColor: AppColor.primaryLight,
        backgroundImage: url.isNotEmpty ? CachedNetworkImageProvider(url) : null,
        child: url.isEmpty
            ? Center(
                child: Text(
                  name.isNotEmpty ? name.characters.first : '友',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: size * 0.4,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
