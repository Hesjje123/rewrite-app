import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';

/// 邀请步骤（流程单步，对应原包 widgets/invite_step_widget）
/// index 从 1 开始；done = true 时显示对勾。
/// data: {title, desc, done}
class InviteStepWidget extends StatelessWidget {
  final int index;
  final String title;
  final String? desc;
  final bool done;

  const InviteStepWidget({
    super.key,
    required this.index,
    this.title = '',
    this.desc,
    this.done = false,
  });

  /// 由 data 构建
  const InviteStepWidget.fromData({
    super.key,
    Map<String, dynamic>? data,
  })  : index = _parseIndex(data?['index'] ?? data?['step']),
        title = (data?['title'] ?? '').toString(),
        desc = data?['desc']?.toString(),
        done = (data?['done'] ?? data?['finished'] ?? false) == true;

  static int _parseIndex(dynamic v) {
    if (v is num) return v.toInt();
    return int.tryParse('$v') ?? 1;
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 序号 / 对勾 + 连接线
          SizedBox(
            width: AppDimen.spacingL,
            child: Column(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: done ? AppColor.success : AppColor.primaryLight,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    done ? Icons.check : Icons.circle,
                    size: 14,
                    color: done ? Colors.white : AppColor.primary,
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 1.5,
                    color: AppColor.divider,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppDimen.spacingS),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppDimen.spacingL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: done
                          ? AppColor.textPrimary
                          : AppColor.textPrimary,
                    ),
                  ),
                  if (desc != null && desc!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      desc!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColor.textSecondary,
                        height: 18,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
