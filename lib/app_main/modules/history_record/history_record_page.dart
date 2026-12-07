import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 浏览历史页（原包 history_record：帖子 + 视频历史 tab）
/// 接口按 /my-view-post-history/list、/video/watched-history/list 对齐后接入。
class HistoryRecordPage extends StatefulWidget {
  const HistoryRecordPage({super.key});

  @override
  State<HistoryRecordPage> createState() => _HistoryRecordPageState();
}

class _HistoryRecordPageState extends State<HistoryRecordPage> {
  int _i = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('浏览历史'),
          bottom: const TabBar(
            tabs: [
              Tab(text: '帖子'),
              Tab(text: '视频'),
            ],
          ),
        ),
        body: TabBarView(
          children: const [
            Center(
              child: Text('帖子历史：/my-view-post-history/list 待接入'),
            ),
            Center(
              child: Text('视频历史：/video/watched-history/list 待接入'),
            ),
          ],
        ),
      ),
    );
  }
}
