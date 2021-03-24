import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_header.dart';
import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';

import 'dropdown_header_theme.dart';

/// dropdownMenu样式
class DSDropdownHeaderStyles extends ExtendTheme<DSDropdownHeaderTheme> {
  /// 构造
  DSDropdownHeaderStyles({
    this.theme,
    this.containerStyles,
    this.labelStyles,
    this.iconStyles,
  });

  /// 自定义主题
  DSDropdownHeaderTheme? theme;

  /// 外层样式
  final DSViewStyles? containerStyles;

  /// title样式
  final DSTextViewStyles? labelStyles;

  /// icon样式
  final DSViewStyles? iconStyles;

  /// 当前组件主题(Null safety)
  DSDropdownHeaderTheme get activeTheme => componentTheme!.merge(theme);

  /// 外层样式
  DSViewStyles getContainerStyles() => DSViewStyles(
    height: 50,
    borderWidth: 1,
    borderColor: Colors.grey,
    display: DSViewStylesDisplay.flex,
    flexDirection: DSViewStylesFlexDirection.row,
  ).merge(containerStyles);


  DSViewStyles getItemStyles(DSDropdownMenuAlign align) => DSViewStyles(
      display: DSViewStylesDisplay.flex,
      justifyContentSize: DSViewStylesJustifyContentSize.min,
      justifyContent: getJustifyContent(align),
      alignItems: DSViewStylesAlignItems.center,
      height: 50,
      borderColor: Colors.grey,
      borderWidth: 1
  ).merge(containerStyles);

  /// 获取对齐方式
  ///
  DSViewStylesJustifyContent? getJustifyContent(DSDropdownMenuAlign align){

    if(align == DSDropdownMenuAlign.center) {
      return DSViewStylesJustifyContent.center;
    }else if(align == DSDropdownMenuAlign.start){
      return DSViewStylesJustifyContent.flexStart;
    }else if(align == DSDropdownMenuAlign.end){
      return DSViewStylesJustifyContent.flexEnd;
    }else if(align == DSDropdownMenuAlign.spaceBetween){
      return DSViewStylesJustifyContent.spaceBetween;
    }else if(align == DSDropdownMenuAlign.spaceAround){
      return DSViewStylesJustifyContent.spaceAround;
    }else {
      return null;
    }

  }

  /// 进度文字样式
  DSTextViewStyles getLabelStyles(bool selected) => DSTextViewStyles(
    color: selected ? activeTheme.labelSelectedColor : activeTheme.labelColor,
    fontSize: activeTheme.labelSize,
  ).merge(labelStyles);
}
