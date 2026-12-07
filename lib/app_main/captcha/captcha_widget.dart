import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../res/app_dimen.dart';
import '../themes/app_color.dart';

/// 滑动拼图验证码（对应原包 captcha 模块）
///
/// UI 完整：背景图 + 拼图缺口 + 可拖动滑块，含成功 / 失败态。
/// 验证逻辑留 TODO：缺口目标位置、拼图图像裁切与最终校验
/// 需要服务端下发（见 build 内 TODO 注释）。
class CaptchaWidget extends StatefulWidget {
  /// 背景图 URL（服务端下发；缺省时本地占位）
  final String? bgImage;

  /// 图片区高度
  final double imageHeight;

  /// 滑块条高度
  final double sliderHeight;

  /// 验证成功回调
  final ValueChanged<bool>? onResult;

  const CaptchaWidget({
    super.key,
    this.bgImage,
    this.imageHeight = 160,
    this.sliderHeight = 44,
    this.onResult,
  });

  @override
  State<CaptchaWidget> createState() => _CaptchaWidgetState();
}

class _CaptchaWidgetState extends State<CaptchaWidget> {
  /// 滑块水平偏移（px）
  double _sliderX = 0;

  /// 缺口目标位置（演示用随机值；TODO 应由服务端下发）
  late final double _targetX;

  bool _succeeded = false;
  bool _failed = false;

  static final Random _random = Random();
  static const double _pieceSize = 40; // 拼图块边长
  static const double _tolerance = 6; // 容差 px
  static const double _handleWidth = 44;

  @override
  void initState() {
    super.initState();
    _targetX = _random.nextDouble() * 0.35 + 0.45; // 45%~80% 屏宽
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details, double maxX) {
    setState(() {
      _sliderX = (_sliderX + details.delta.dx).clamp(0.0, maxX).toDouble();
    });
  }

  void _onHorizontalDragEnd(double maxX) {
    if (_succeeded) return;
    // TODO(验证逻辑)：真实校验应：
    //   1. 携带滑动轨迹（x、dx 序列、时长）请求 captcha 校验接口；
    //   2. 由服务端返回缺口真实位置并比对 |sliderX - targetX| <= 容差；
    //   3. 本地先按演示的随机缺口位置做容差判断。
    final ok = (_sliderX - _targetX).abs() <= _tolerance;
    if (ok) {
      setState(() => _succeeded = true);
      widget.onResult?.call(true);
    } else {
      setState(() => _failed = true);
      widget.onResult?.call(false);
      Future.delayed(const Duration(milliseconds: 600), () {
        if (mounted) {
          setState(() {
            _failed = false;
            _sliderX = 0;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final trackWidth = constraints.maxWidth;
        final maxX =
            (trackWidth - _handleWidth).clamp(0.0, double.infinity).toDouble();
        final targetPx = _targetX * trackWidth;
        final pieceY =
            (widget.imageHeight - _pieceSize) / 2; // 拼图块垂直居中

        final barColor = _succeeded
            ? AppColor.success
            : (_failed ? AppColor.error : const Color(0xFFD8DBE0));
        final tipText = _succeeded
            ? '验证成功'
            : (_failed ? '验证失败，请重试' : '向右滑动完成验证');

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 图片区
            ClipRRect(
              borderRadius: BorderRadius.circular(AppDimen.radiusM),
              child: SizedBox(
                height: widget.imageHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl: widget.bgImage ?? '',
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(color: Color(0xFFEEEEEE)),
                      errorWidget: (_, __, ___) => Container(
                        color: Color(0xFFE0E0E0),
                        child: const Icon(Icons.extension,
                            size: 56, color: Colors.white70),
                      ),
                    ),
                    // 拼图缺口（半透明黑块；TODO 真实缺口形状由服务端拼图图决定）
                    Positioned(
                      left: targetPx - _pieceSize / 2,
                      top: pieceY,
                      child: Container(
                        width: _pieceSize,
                        height: _pieceSize,
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                    // 可拖动拼图块
                    Positioned(
                      left: _sliderX,
                      top: pieceY,
                      child: Container(
                        width: _pieceSize,
                        height: _pieceSize,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: Colors.white,
                            width: 2,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black38,
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.extension,
                            color: Colors.white70, size: 22),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppDimen.spacingS),
            // 滑块条
            SizedBox(
              height: widget.sliderHeight,
              child: Stack(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: BorderRadius.circular(widget.sliderHeight),
                    ),
                    child: Center(
                      child: Text(
                        tipText,
                        style: const TextStyle(
                          color: AppColor.textPrimary,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: _sliderX,
                    child: GestureDetector(
                      onHorizontalDragUpdate: (d) =>
                          _onHorizontalDragUpdate(d, maxX),
                      onHorizontalDragEnd: (_) => _onHorizontalDragEnd(maxX),
                      child: Container(
                        width: _handleWidth,
                        height: widget.sliderHeight - 8,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        decoration: BoxDecoration(
                          color: _succeeded || _failed
                              ? barColor
                              : AppColor.primary,
                          borderRadius: BorderRadius.circular(
                            widget.sliderHeight - 8,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.arrow_forward,
                            color: Colors.white, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
