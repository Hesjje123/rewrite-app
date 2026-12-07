import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';

/// 视频详情页（原包 videos 模块；charge_amount 付费解锁整块已删，全片可播）
class VideoDetailPage extends StatefulWidget {
  const VideoDetailPage({super.key});

  @override
  State<VideoDetailPage> createState() => _VideoDetailPageState();
}

class _VideoDetailPageState extends State<VideoDetailPage> {
  late String _id = Get.parameters['id'] ?? '';
  Map<String, dynamic>? _video;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      _video = await ApiEndPoint.videoDetail(_id);
    } catch (e) {
      Get.snackbar('提示', e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final url = _video?['playUrl'] ?? _video?['url'] ?? '';
    return Scaffold(
      appBar: AppBar(title: Text(_video?['title'] ?? '视频')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: url.isEmpty
                      ? const AspectRatio(
                          child: Center(child: Text('视频源字段待按原包 videos 模块对齐')))
                      : ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(8)),
                          child: VideoPlayerLite(url: url),
                        ),
                ),
                Expanded(
                  child: ListView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          _video?['title'] ?? '',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(_video?['description'] ?? ''),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

/// 轻量播放器占位：重建时用 video_player 或 ijkplayer 替换
class VideoPlayerLite extends StatelessWidget {
  final String url;
  const VideoPlayerLite({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black,
      child: const Center(
        child: Text('播放器占位：接入 video_player / ijkplayer', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
