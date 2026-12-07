import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 邀请页（原包 invite 模块：我的邀请码 + 分享）
/// 接口按 /user/add-invite-code、/user/share-app 对齐后接入。
class InvitePage extends StatelessWidget {
  const InvitePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('邀请')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(Icons.qr_code, size: 120),
                  SizedBox(height: 12),
                  Text('我的邀请码', style: TextStyle(fontSize: 16)),
                  SizedBox(height: 4),
                  Text('邀请码展示位：按 /user/getQrcodeToken 重建',
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share),
                  label: const Text('分享 App'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.card_membership),
                  label: const Text('填写邀请码'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text('规则说明（invite_rule_widget）',
              style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
