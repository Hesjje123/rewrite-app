import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 外网入口页（原包 outer_net：代理/线路切换）
/// 线路接口按原包 net_entry(/check-line/list) 对齐后接入。
class OuterNetPage extends StatelessWidget {
  const OuterNetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('外网入口')),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.lan),
            title: Text('当前线路'),
            subtitle: Text('按 /check-line/list 重建线路选择'),
          ),
          ListTile(
            leading: Icon(Icons.swap_horiz),
            title: Text('切换线路'),
            subtitle: Text('outer_net_controller'),
          ),
          ListTile(
            leading: Icon(Icons.link),
            title: Text('复制外网地址'),
            subtitle: Text('net_entry'),
          ),
        ],
      ),
    );
  }
}
