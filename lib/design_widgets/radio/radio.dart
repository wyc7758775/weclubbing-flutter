
import 'package:flutter/material.dart';

import '../design_widgets.dart';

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
class DSRadio extends StatefulWidget{

  ///单选框
  DSRadio({
    Key? key,
    this.styles,
    this.onPress,
    this.text,
    this.disabled,
    this.labelDisabled,
    this.checked,
    this.onChange,
    this.checkedIcon,
    this.normalColor,
    this.normalIcon,
    this.checkedColor,
    this.labelColor,
    this.labelSize,
    this.iconSize,
    this.shape,
    this.radioDirection = DSRadioDirection.left,
    this.spacing = 10
  }):super(key: key);

  /// 样式
  final DSViewStyles? styles;

  /// 点击后回调
  final VoidCallback? onPress;

  /// 复选框文字
  final String? text;

  /// 是否可用
  final bool? disabled;

  /// 文字是否可点击
  final bool? labelDisabled;

  /// 是否选中
  bool? checked;

  /// 选中回调
  Function(bool?)? onChange;

  ///选中图标
  DSIcon? checkedIcon;

  ///未选中图标
  DSIcon? normalIcon;

  ///未选中颜色
  Color? normalColor;

  ///选中颜色
  Color? checkedColor;

  ///文字颜色
  Color? labelColor;

  ///文字大小
  double? labelSize;

  ///图标大小
  double? iconSize;

  ///图标形状 ，圆形，方形
  DSRadioShape? shape;

  ///文字方向
  DSRadioDirection? radioDirection;

  ///图标与文字间距
  double? spacing;

  @override
  State<StatefulWidget> createState() {
    return DSRadioState();
  }

}

///单选框state
class DSRadioState extends State<DSRadio>{

  DSViewStyles get _containerStyles => DSViewStyles(
    display: DSViewStylesDisplay.flex,
    flexWrap: DSViewStylesFlexWrap.wrap,
    flexDirection: DSViewStylesFlexDirection.row,
    justifyContent: DSViewStylesJustifyContent.flexStart,
    alignItems: DSViewStylesAlignItems.center,
  ).merge(widget.styles);

  @override
  Widget build(BuildContext context) {
    DSIcon? icon;

    List<Widget> children = [];

    if(widget.checked ?? false){
      icon =
          widget.checkedIcon ??
          DSIcon(
            widget.shape == DSRadioShape.circle
                ? DSIcons.checked
                : DSIcons.success,
            size: widget.iconSize,
            color: (widget.disabled ?? true)
                ? (widget.checkedColor ?? Colors.blue)
                : Colors.grey,
          );
    }else{
      icon =
          widget.normalIcon ??
          DSIcon(
            widget.shape == DSRadioShape.circle
                ? DSIcons.circle
                : DSIcons.cross,
            size: widget.iconSize,
            color: (widget.disabled ?? true)
                ? (widget.normalColor ?? Colors.black)
                : Colors.grey,
          );
    }

    children.add(icon);
    children.add(DSTouchable(
      onPress: () {
        if (widget.labelDisabled ?? true) {
          _click();
        }
      },
      child: DSView(
        styles: DSViewStyles(marginLeft: widget.radioDirection == DSRadioDirection.left ? widget.spacing : 0,marginRight: widget.radioDirection == DSRadioDirection.right ? widget.spacing : 0,),
        children: [
          DSTextView(
            text: widget.text,
            styles: DSTextViewStyles(
                color: (widget.disabled ?? true)
                    ? (widget.labelColor ?? Colors.black)
                    : Colors.grey),
          )
        ],
      ),
    ));

    if((widget.radioDirection ?? DSRadioDirection.left) == DSRadioDirection.right){
      var temp = children[0];
      children[0] = children[1];
      children[1] = temp;
    }

    return DSTouchable(
      onPress: _click,
      child: DSView(
        styles: _containerStyles,
        children: children,
      ),
    );
  }

  void _click() {
    if (!(widget.disabled ?? true)) {
      return;
    }
    widget.checked = true;
    if(widget.onChange != null){
      widget.onChange!(widget.checked);
    }
    setState(() {});
  }

}