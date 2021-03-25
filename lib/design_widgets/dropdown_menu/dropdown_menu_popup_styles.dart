import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_header.dart';
import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';

import 'dropdown_menu_popup_theme.dart';

/// dropdownMenu样式
class DSDropdownMenuPopupStyles extends ExtendTheme<DSDropdownMenuPopupTheme> {
  /// 构造
  DSDropdownMenuPopupStyles({
    this.theme,
    this.containerStyles,
    this.labelStyles,
    this.iconStyles,
  });

  /// 自定义主题
  DSDropdownMenuPopupTheme? theme;

  /// 外层样式
  final DSViewStyles? containerStyles;

  /// title样式
  final DSTextViewStyles? labelStyles;

  /// icon样式
  final DSViewStyles? iconStyles;

  /// 当前组件主题(Null safety)
  DSDropdownMenuPopupTheme get activeTheme => componentTheme!.merge(theme);

  /// 外层样式
  DSViewStyles getContainerStyles(DSDropdownMenuAlign align) => DSViewStyles(
    display: DSViewStylesDisplay.flex,
    justifyContentSize: DSViewStylesJustifyContentSize.min,
    justifyContent: getJustifyContent(align),
    alignItems: DSViewStylesAlignItems.center,
    height: 45,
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
