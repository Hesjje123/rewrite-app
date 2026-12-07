import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/post_card_widget.dart';

/// 搜索结果页（原包 search_result_controller 骨架）
/// 真实搜索接口按原包 search_repository 对齐后接入 ApiEndPoint。
class SearchResultPage extends StatefulWidget {
  final String keyword;
  const SearchResultPage({super.key, required this.keyword});

  @override
  State<SearchResultPage> createState() => _SearchResultPageState();
}

class _SearchResultPageState extends State<SearchResultPage> {
  List<dynamic> _results = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    // TODO(接口对齐): 接 search_repository 对应接口，
    // 服务端返回命中列表；此处先给空态 UI，避免假数据
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) setState(() => _loading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('“${widget.keyword}”的搜索结果'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _results.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.search_off, size: 48),
                      const SizedBox(height: 8),
                      const Text('没有找到相关内容'),
                      const SizedBox(height: 4),
                      const Text('接口对齐后自动显示结果',
                          style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: _results.length,
                  itemBuilder: (_, i) => PostCardWidget(
                    data: _results[i],
                    onTap: () {},
                  ),
                ),
    );
  }
}
