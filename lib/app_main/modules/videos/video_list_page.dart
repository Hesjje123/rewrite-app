import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../net/api_end_point.dart';
import '../../widgets/video_card_widget.dart';
import 'video_detail_page.dart';

/// 视频列表页（原包 home/videoCategory + videos 模块）
class VideoListPage extends StatefulWidget {
  const VideoListPage({super.key});

  @override
  State<VideoListPage> createState() => _VideoListPageState();
}

class _VideoListPageState extends State<VideoListPage> {
  List<dynamic> _videos = [];
  int _page = 1;
  bool _loading = true;
  bool _noMore = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load({bool refresh = false}) async {
    if (_loading && !refresh) return;
    setState(() => _loading = true);
    try {
      final res = await ApiEndPoint.videoList(_page);
      final list = res['list'] as List? ?? [];
      if (refresh) {
        _videos = list;
      } else {
        _videos = [..._videos, ...list];
      }
      _noMore = list.length < 10;
      if (!_noMore) _page += 1;
    } catch (e) {
      Get.snackbar('提示', e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('视频')),
      body: RefreshIndicator(
        onRefresh: () => _load(refresh: true),
        child: NotificationListener<ScrollNotification>(
          onNotification: (n) {
            if (n.metrics.pixels >= n.metrics.maxScrollExtent - 200 &&
                !_loading &&
                !_noMore) {
              _load();
            }
            return false;
          },
          child: _videos.isEmpty
              ? const Center(child: Text('暂无视频'))
              : ListView.builder(
                  itemCount: _videos.length,
                  itemBuilder: (_, i) => VideoCardWidget(
                    data: _videos[i],
                    onTap: () => Get.toNamed('/videoDetail/${_videos[i]['id']}'),
                  ),
                ),
        ),
      ),
    );
  }
}
