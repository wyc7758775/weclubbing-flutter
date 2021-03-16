import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/theme/theme_components.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:get/get.dart' as getx;

import '../design_widgets.dart';

///复选框形状
enum DSCheckboxShape {
  ///圆形
  circle,

  ///方形
  square,
}

///复选框方向
enum DSCheckboxDirection {
  /// 文字在左
  left,

  /// 文字在右
  right,
}

///复选框
class DSCheckbox extends StatefulWidget {

  ///复选框
  DSCheckbox(
      {Key? key,
      this.styles,
      this.onPress,
      this.text,
      this.check = false,
      this.enable = true,
      this.labelDisabled = true,
      this.onChange,
      this.checkedIcon,
      this.checkedColor,
      this.normalIcon,
      this.normalColor,
      this.labelColor,
      this.labelSize = 14,
      this.iconSize = 20,
      this.checkboxDirection = DSCheckboxDirection.left,
      this.spacing,
      this.shape = DSCheckboxShape.circle})
      : super(key: key);

  /// 样式
  final DSViewStyles? styles;

  /// 点击后回调
  final VoidCallback? onPress;

  /// 复选框文字
  final String? text;

  /// 是否可用
  final bool? enable;

  /// 文字是否可点击
  final bool? labelDisabled;

  /// 是否选中
  bool? check;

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
  DSCheckboxShape? shape;

  ///文字方向
  DSCheckboxDirection? checkboxDirection;

  ///图标与文字间距
  double? spacing;

  @override
  State<StatefulWidget> createState() {
    return DSCheckBoxState();
  }
}

///复选框State
class DSCheckBoxState extends State<DSCheckbox> {
  DSViewStyles get _containerStyles => DSViewStyles(
        display: DSViewStylesDisplay.flex,
        flexWrap: DSViewStylesFlexWrap.wrap,
        flexDirection: DSViewStylesFlexDirection.row,
        justifyContent: DSViewStylesJustifyContent.flexStart,
        alignItems: DSViewStylesAlignItems.center,
      ).merge(widget.styles);

  final ThemeComponents _themeComponents = Get.find<ThemeController>().themeModel.value!.customTheme.themeConfig.components;

  @override
  Widget build(BuildContext context) {

    DSIcon? icon;

    List<Widget> children = [];

    if(widget.check ?? false){
      icon =
            widget.checkedIcon ??
            DSIcon(
            widget.shape == DSCheckboxShape.circle
                ? DSIcons.checked
                : DSIcons.success,
            size: widget.iconSize,
            color: (widget.enable ?? true)
                ? (widget.checkedColor ?? Colors.blue)
                : Colors.grey,
          );
    }else{
      icon =
            widget.normalIcon ??
            DSIcon(
            widget.shape == DSCheckboxShape.circle
                ? DSIcons.circle
                : DSIcons.cross,
            size: widget.iconSize,
            color: (widget.enable ?? true)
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
//        styles: DSViewStyles(marginLeft: widget.checkboxDirection == DSCheckboxDirection.left ? (widget.spacing??_themeComponents.checkboxSpacing) : 0,marginRight: widget.checkboxDirection == DSCheckboxDirection.right ? (widget.spacing??_themeComponents.checkboxSpacing) : 0,),
        children: [
          DSTextView(
            text: widget.text,
            styles: DSTextViewStyles(
                color: (widget.enable ?? true)
                    ? (widget.labelColor ?? Colors.black)
                    : Colors.grey),
          )
        ],
      ),
    ));

    if((widget.checkboxDirection ?? DSCheckboxDirection.left) == DSCheckboxDirection.right){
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
    if (!(widget.enable ?? true)) {
      return;
    }
    widget.check = !(widget.check ?? false);
    if (widget.onChange != null) {
      widget.onChange!(widget.check);
    }
    setState(() {});
  }
}
