import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';

/// 分类标签行（对应原包 widgets/category_chip_row）
/// 支持横向滚动，选中态高亮。
/// data: List<String> 或 List<Map>（{name / label, key}）
class CategoryChipRow extends StatelessWidget {
  final List<dynamic> data;
  final String selectedKey;
  final String selectedLabel;
  final ValueChanged<Map<String, dynamic>>? onSelected;

  const CategoryChipRow({
    super.key,
    required this.data,
    this.selectedKey = '',
    this.selectedLabel = '',
    this.onSelected,
  });

  /// 由 key 取 label
  String _labelOf(Map<String, dynamic> item) {
    final name = item['name'] ?? item['label'] ?? item['key'] ?? '';
    return name.toString();
  }

  String _keyOf(Map<String, dynamic> item) {
    final key = item['key'] ?? item['name'] ?? '';
    return key.toString();
  }

  bool _isSelected(Map<String, dynamic> item) {
    return _keyOf(item) == selectedKey ||
        _labelOf(item) == selectedLabel;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimen.spacingL),
        itemCount: data.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppDimen.spacingS),
        itemBuilder: (context, index) {
          final raw = data[index];
          final Map<String, dynamic> item;
          if (raw is Map) {
            item = Map<String, dynamic>.from(raw);
          } else {
            item = {'key': raw.toString(), 'name': raw.toString()};
          }
          final selected = _isSelected(item);
          final label = _labelOf(item);

          return GestureDetector(
            onTap: () => onSelected?.call(item),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimen.spacingL,
                vertical: AppDimen.spacingS,
              ),
              decoration: BoxDecoration(
                color: selected ? AppColor.primaryLight : Colors.transparent,
                borderRadius: BorderRadius.circular(AppDimen.radiusL),
                border: Border.all(
                  color: selected ? AppColor.primary : AppColor.divider,
                ),
              ),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  color: selected ? AppColor.primary : AppColor.textSecondary,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
