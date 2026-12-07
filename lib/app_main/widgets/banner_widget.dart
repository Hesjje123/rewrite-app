import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';

/// 横幅组件（对应原包 widgets/banner_widget）
/// data: {image / imageUrl, title, subtitle}
class BannerWidget extends StatelessWidget {
  final Map<String, dynamic>? data;
  final double height;
  final VoidCallback? onTap;

  const BannerWidget({
    super.key,
    this.data,
    this.height = AppDimen.bannerHeight,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final d = data ?? const <String, dynamic>{};
    final url = (d['image'] ?? d['imageUrl'] ?? '').toString();
    final title = (d['title'] ?? '').toString();
    final subtitle = (d['subtitle'] ?? '').toString();

    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimen.radiusM),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: url,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(color: Color(0xFFEEEEEE)),
              errorWidget: (_, __, ___) => Container(
                color: Color(0xFFEEEEEE),
                child: const Icon(Icons.image_outlined, size: 40),
              ),
            ),
            if (title.isNotEmpty || subtitle.isNotEmpty)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black54],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (title.isNotEmpty)
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      if (subtitle.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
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
