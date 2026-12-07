import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';

/// 邀请码二维码组件（对应原包 widgets/invite_qr_code_widget）
///
/// TODO(依赖)：原包二维码由 qr_flutter（QrImageView）渲染，pubspec.yaml
/// 暂无 qr_flutter 依赖，此处先以占位 UI + 邀请码文本呈现；
/// 后续在 pubspec.yaml 添加依赖后，把 Center 的 Icon 换成：
///   QrImageView(data: inviteCode ?? '', version: QrVersions.auto)
/// 其余布局保持不变。
class InviteQrCodeWidget extends StatelessWidget {
  final String? inviteCode;
  final double boxSize;

  const InviteQrCodeWidget({
    super.key,
    this.inviteCode,
    this.boxSize = 180,
  });

  @override
  Widget build(BuildContext context) {
    final code = inviteCode ?? '';
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: boxSize,
            height: boxSize,
            padding: const EdgeInsets.all(AppDimen.spacingL),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppDimen.radiusM),
              border: Border.all(color: AppColor.divider),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.qr_code_2,
                  size: boxSize * 0.6,
                  color: AppColor.textPrimary,
                ),
                const SizedBox(height: AppDimen.spacingS),
                Text(
                  '二维码占位',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColor.textHint,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimen.spacingM),
          if (code.isNotEmpty)
            Text(
              '邀请码：$code',
              style: const TextStyle(
                fontSize: 14,
                color: AppColor.textSecondary,
              ),
            ),
          const SizedBox(height: AppDimen.spacingS),
          const Text(
            '使用 App 扫一扫，即可加入',
            style: TextStyle(fontSize: 12, color: AppColor.textHint),
          ),
        ],
      ),
    );
  }
}
