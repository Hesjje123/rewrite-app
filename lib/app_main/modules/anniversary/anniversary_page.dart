import 'package:flutter/material.dart';

/// 周年/活动页骨架（原包 anniversary 模块）
class AnniversaryPage extends StatelessWidget {
  const AnniversaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('周年活动')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cake, size: 64),
            SizedBox(height: 12),
            Text('活动页骨架（jinzi_activity / aniversary 模块）'),
          ],
        ),
      ),
    );
  }
}
