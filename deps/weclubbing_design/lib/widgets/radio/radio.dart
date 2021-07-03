import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';

///复选框形状
enum DSRadioShape {
  ///圆形
  circle,

  ///方形
  square,
}

///复选框方向
enum DSRadioDirection {
  /// 文字在左
  left,

  /// 文字在右
  right,
}

///单选框
class DSRadio extends StatefulWidget {
  ///单选框
  ///
  DSRadio({
    Key? key,
    this.title,
    this.labelDirection = CheckerLabelDirection.left,
    this.padding,
    this.value = false,
    this.onChanged,
    this.mainAxisSize = MainAxisSize.max,
    this.isDisable = false,
    this.activeView,
    this.disableView,
    this.unActiveView,
  }) : super(key: key);

  /// 标题
  Widget? title;

  /// 图标方向
  CheckerLabelDirection? labelDirection;

  /// 边距
  EdgeInsetsGeometry? padding;

  /// 值
  bool value;

  /// 点击事件
  Function(bool?)? onChanged;

  /// 主轴应占用多少空间
  MainAxisSize? mainAxisSize;

  /// 是否禁用
  bool? isDisable;

  /// 启用icon
  Widget? activeView;

  /// 未启用icon
  Widget? unActiveView;

  /// 禁用icon
  Widget? disableView;

  @override
  State<StatefulWidget> createState() {
    return DSRadioState();
  }
}

///单选框state
class DSRadioState extends State<DSRadio> {
  /// 启用视图
  Widget _activeView() {
    return widget.activeView ??
        const Icon(
          Icons.radio_button_checked,
          color: Color(0xFF2E6DFF),
        );
  }

  /// 未启用视图
  Widget _unActiveView() {
    return widget.unActiveView ??
        const Icon(
          Icons.radio_button_unchecked,
          color: Color(0xFFABB1B8),
        );
  }

  /// 禁用视图
  Widget _disableView() {
    return widget.disableView ??
        const Icon(
          Icons.radio_button_unchecked,
          color: Color(0xFFDADEE2),
        );
  }

  @override
  Widget build(BuildContext context) {
    return DSCheckbox(
      title: widget.title,
      labelDirection: widget.labelDirection,
      padding: widget.padding,
      value: widget.value,
      onChanged: widget.onChanged,
      mainAxisSize: widget.mainAxisSize,
      isDisable: widget.isDisable,
      activeView: _activeView(),
      unActiveView: _unActiveView(),
      disableView: _disableView(),
    );
  }
}
