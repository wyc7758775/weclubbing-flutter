import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 类型
typedef IndexedWidgetBuilder = Widget Function(DSOverlayFutureFunc cancel);

/// create by 韦斌 on 2021/8/5 15:36
/// 说明: 基础组件-自定义弹窗
class CustomizePopUpsPage {
  ///
  static void popUps({
    required IndexedWidgetBuilder builder,
    AlignmentGeometry alignment = Alignment.bottomCenter,
    bool isClickMaskClose = true,
    bool? safeAreaBottom = true,
    bool? safeAreaTop = true,
  }) {
    DSOverlay.showAnimationWidget(
      animationDuration: const Duration(milliseconds: 200),
      animationReverseDuration: const Duration(milliseconds: 200),
      // maskAnimation: maskAnimation,
      contentAnimation: (
        AnimationController controller,
        DSOverlayFutureFunc cancelFunc,
        Widget child,
      ) {
        Widget _child = child;
        _child = DSOverlaySlideUpDownAnimation(controller, cancelFunc, _child);
        _child = Align(
          alignment: alignment,
          child: _child,
        );

        return SafeArea(
          top: safeAreaTop!,
          bottom: safeAreaBottom!,
          child: _child,
        );
      },
      groupKey: "shareCardKey",
      backButtonBehavior: DSOverlayBackButtonBehavior.close,
      allowClick: false,
      clickClose: isClickMaskClose, // 点击遮罩关闭
      crossPage: false,
      onlyOne: true,
      enableKeyboardSafeArea: false,
      builder: builder,
    );
  }
}
