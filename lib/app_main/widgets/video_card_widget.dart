import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// 视频卡片（复用原包 widgets/video_card_widget）
class VideoCardWidget extends StatelessWidget {
  final Map<String, dynamic>? data;
  final VoidCallback? onTap;
  const VideoCardWidget({super.key, this.data, this.onTap});

  @override
  Widget build(BuildContext context) {
    final d = data ?? const <String, dynamic>{};
    final cover = d['cover'] ?? d['coverUrl'] ?? '';
    final duration = d['duration'] ?? '';
    final title = d['title'] ?? d['desc'] ?? '';
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(4)),
                    child: CachedNetworkImage(
                      imageUrl: cover is String ? cover : '',
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(color: Color(0xFFEEEEEE)),
                      errorWidget: (_, __, ___) => Container(
                        color: Color(0xFFEEEEEE),
                        child: const Icon(Icons.play_circle_outline,
                            size: 40),
                      ),
                    ),
                  ),
                  if (duration.toString().isNotEmpty)
                    Positioned(
                      right: 8,
                      bottom: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(duration.toString(),
                            style: const TextStyle(
                                color: Colors.white, fontSize: 11)),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }
}
