import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';

/// 邀请规则说明（对应原包 widgets/invite_rule_widget）
/// rules: List<Map>，每项 {text / content}
class InviteRuleWidget extends StatelessWidget {
  final String title;
  final List<dynamic> rules;

  const InviteRuleWidget({
    super.key,
    this.title = '邀请规则',
    required this.rules,
  });

  @override
  Widget build(BuildContext context) {
    final ruleList = <Map<String, dynamic>>[];
    for (final raw in rules) {
      if (raw is Map) {
        ruleList.add(Map<String, dynamic>.from(raw));
      } else {
        ruleList.add({'text': raw.toString()});
      }
    }

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimen.spacingL,
        vertical: AppDimen.spacingS,
      ),
      padding: const EdgeInsets.all(AppDimen.spacingL),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(AppDimen.radiusM),
        border: Border.all(color: AppColor.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.rule, size: AppDimen.iconM, color: AppColor.primary),
              const SizedBox(width: AppDimen.spacingS),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimen.spacingM),
          ...ruleList.map((r) {
            final text = (r['text'] ?? r['content'] ?? '').toString();
            if (text.isEmpty) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(bottom: AppDimen.spacingS),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_outline,
                      size: AppDimen.iconS, color: AppColor.primary),
                  const SizedBox(width: AppDimen.spacingS),
                  Expanded(
                    child: Text(
                      text,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColor.textSecondary,
                        height: 20,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
