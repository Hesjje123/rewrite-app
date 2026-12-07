import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// 帖子卡片（复用原包 widgets/post_card_widget）
class PostCardWidget extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onTap;
  const PostCardWidget({
    super.key,
    required this.data,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final author = data['nickname'] ?? data['author'] ?? '';
    final content = data['content'] ?? data['desc'] ?? '';
    final likeCount = data['likeCount'] ?? data['like_count'] ?? 0;
    final images = (data['images'] ?? data['imageList']) as List? ?? [];
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: Color(0xFFE0E0E0),
                    backgroundImage: author.isNotEmpty
                        ? CachedNetworkImageProvider(author)
                        : null,
                    child: author.isEmpty
                        ? const Icon(Icons.person, size: 16)
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Text(author, style: const TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
              if (content.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(content, maxLines: 3, overflow: TextOverflow.ellipsis),
              ],
              if (images.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CachedNetworkImage(
                      imageUrl: (images[0] is String ? images[0] : '') as String,
                      imageBuilder: (_, __) => const SizedBox(),
                      placeholder: (_, __) => Container(
                        height: 160,
                        color: Color(0xFFEEEEEE),
                      ),
                      errorWidget: (_, __, ___) => Container(
                        height: 160,
                        color: Color(0xFFEEEEEE),
                        child: const Center(child: Icon(Icons.broken_image)),
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.favorite_border, size: 16),
                  const SizedBox(width: 4),
                  Text('$likeCount'),
                  const Spacer(),
                  const Icon(Icons.chat_bubble_outline, size: 16),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
