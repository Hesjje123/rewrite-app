import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 官方群页（原包 official_group 骨架）。
/// 说明：原包为「官方交流群」列表 + 入群（二维码/口令）。
/// 服务端群接口未在 ApiEndPoint 登记，本页先做骨架 UI（群卡片 + 占位人数），
/// 「加入官方群」按钮给出占位提示；按原包逐页重建后：
/// 1. 在 ApiEndPoint 登记群列表 / 入群接口，服务端同步配置路由；
/// 2. 接入登录态（群列表按账号过滤，入群后本地记录所在群）；
/// 3. 补二维码 / 群口令分享（对应原包 share + 官方群模块）。
class OfficialGroupPage extends StatefulWidget {
  const OfficialGroupPage({super.key});

  @override
  State<OfficialGroupPage> createState() => _OfficialGroupPageState();
}

class _OfficialGroupPageState extends State<OfficialGroupPage> {
  // 骨架占位数据，按原包字段名预留（name / desc / memberCount / official）
  final List<Map<String, dynamic>> _groups = const [
    {
      'name': '官方交流一群',
      'desc': '新 App 内测与反馈收集',
      'memberCount': 1286,
      'official': true,
    },
    {
      'name': '深夜树洞二群',
      'desc': '心事互助与匿名聊天',
      'memberCount': 736,
      'official': true,
    },
    {
      'name': '城市搭子群',
      'desc': '同城面基 / 周末活动',
      'memberCount': 318,
      'official': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('官方群')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '骨架页：按原包 official_group 重建后接入群接口。',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          for (final g in _groups) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Color(0xFFE3F2FD),
                          child: const Icon(Icons.groups, color: Colors.blue),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(g['name'] as String,
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600)),
                              if (g['official'] == true)
                                Container(
                                  margin: const EdgeInsets.only(top: 4),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                                    color: Color(0xFFE3F2FD),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text('官方',
                                      style: TextStyle(
                                          fontSize: 10, color: Colors.blue)),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(g['desc'] as String,
                        style: const TextStyle(
                            fontSize: 13, color: Color(0xFF616161))),
                    const SizedBox(height: 6),
                    Text('${g['memberCount']} 成员',
                        style: const TextStyle(
                            fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Get.snackbar(
                          '提示',
                          '入群接口重建后接入（群二维码 / 口令）',
                        ),
                        child: const Text('加入该群'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}
