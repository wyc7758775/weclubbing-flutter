import 'package:flutter/material.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/theme/theme_config.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 单元格
class DSCell extends GetView<ThemeController> {
  /// 构造
  DSCell({
    Key? key,
    this.title,
    this.titleWidget,
    this.value,
    this.valueWidget,
    this.label,
    this.labelWidget,
    this.size = CellSize.normal,
    this.leftIcon,
    this.leftIconWidget,
    this.rightIcon,
    this.rightIconWidget,
    bool? border,
    // this.required = false,
    this.center = false,
    this.arrowDirection,
    this.onPress,
    this.onLongPress,
    this.containerStyles,
    this.contentContainerStyles,
    this.leftIconContainerStyles,
    this.rightIconContainerStyles,
    this.titleContainerStyles,
    this.titleStyles,
    this.valueContainerStyles,
    this.valueStyles,
    this.labelContainerStyles,
    this.labelStyles,
  })  : border = border ?? true,
        super(key: key);

  /// 左侧标题
  final String? title;

  /// 左侧标题组件
  final Widget? titleWidget;

  /// 右侧内容
  final String? value;

  /// 右侧内容组件
  final Widget? valueWidget;

  /// 标题下方的描述信息
  final String? label;

  /// 标题下方的描述信息组件
  final Widget? labelWidget;

  /// 单元格大小，可选值为 normal large
  final CellSize size;

  /// 左侧图标
  final IconData? leftIcon;

  /// 左侧图标组件
  final Widget? leftIconWidget;

  /// 右侧图标
  final IconData? rightIcon;

  /// 右侧图标组件
  final Widget? rightIconWidget;

  /// 是否显示内边框
  bool border;

  /// 是否显示表单必填星号
  // final bool required;

  /// center
  final bool center;

  /// 箭头方向，可选值为 left right up down
  final CellArrowDirection? arrowDirection;

  /// 点击回调
  final VoidCallback? onPress;

  /// 长按回调
  final VoidCallback? onLongPress;

  /// 外层样式
  final DSViewStyles? containerStyles;

  /// 内容外层样式
  final DSViewStyles? contentContainerStyles;

  /// 左侧图标外层样式
  final DSViewStyles? leftIconContainerStyles;

  /// 右侧图标外层样式
  final DSViewStyles? rightIconContainerStyles;

  /// 标题外层样式
  final DSViewStyles? titleContainerStyles;

  /// 标题样式
  final DSTextViewStyles? titleStyles;

  /// 右侧内容外层样式
  final DSViewStyles? valueContainerStyles;

  /// 右侧内容样式
  final DSTextViewStyles? valueStyles;

  /// 描述外层样式
  final DSViewStyles? labelContainerStyles;

  /// 右侧样式
  final DSTextViewStyles? labelStyles;

  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value!.customTheme.themeConfig;

  /// 外层样式
  DSViewStyles get _containerStyles => DSViewStyles(
        paddingHorizontal: themeConfig.components.cellHorizontalPadding,
        backgroundColor: themeConfig.components.cellBackgroundColor,
      ).merge(containerStyles);

  /// 内容外层样式
  DSViewStyles get _contentContainerStyles => DSViewStyles(
        paddingVertical: size == CellSize.normal
            ? themeConfig.components.cellVerticalPadding
            : themeConfig.components.cellLargeVerticalPadding,
        alignItems: DSViewStylesAlignItems.center,
      ).merge(contentContainerStyles);

  /// 左侧图标外层样式
  DSViewStyles get _leftIconContainerStyles => DSViewStyles(
        marginRight: themeConfig.base.spaceXs,
      ).merge(leftIconContainerStyles);

  /// 右侧图标外层样式
  DSViewStyles get _rightIconContainerStyles => DSViewStyles(
        marginLeft: themeConfig.base.spaceXs,
      ).merge(rightIconContainerStyles);

  /// 标题外层样式
  DSViewStyles get _titleContainerStyles =>
      DSViewStyles().merge(titleContainerStyles);

  /// 标题样式
  DSTextViewStyles get _titleStyles => DSTextViewStyles(
        color: themeConfig.components.cellTextColor,
        fontSize: size == CellSize.normal
            ? themeConfig.components.cellFontSize
            : themeConfig.components.cellLargeTitleFontSize,
        // lineHeight: themeConfig.components.cellLineHeight,
      ).merge(titleStyles);

  /// 右侧内容外层样式
  DSViewStyles get _valueContainerStyles => DSViewStyles(
        justifyContent: DSViewStylesJustifyContent.center,
        alignItems: hasTitle
            ? DSViewStylesAlignItems.flexEnd
            : DSViewStylesAlignItems.flexStart,
      ).merge(valueContainerStyles);

  /// 右侧内容样式
  DSTextViewStyles get _valueStyles => _titleStyles
      .copyWith(
        color: themeConfig.components.cellValueColor,
      )
      .merge(valueStyles);

  /// 描述外层样式
  DSViewStyles get _labelContainerStyles => DSViewStyles(
        marginTop: !center ? 0 : themeConfig.components.cellLabelMarginBottom,
        marginBottom: center ? 0 : themeConfig.components.cellLabelMarginBottom,
      ).merge(labelContainerStyles);

  /// 右侧样式
  DSTextViewStyles get _labelStyles => DSTextViewStyles(
        color: themeConfig.components.cellLabelColor,
        fontSize: size == CellSize.normal
            ? themeConfig.components.cellLabelFontSize
            : themeConfig.components.cellLargeLabelFontSize,
        // lineHeight: themeConfig.components.cellLabelLineHeight,
      ).merge(labelStyles);

  /// 是否可点击
  bool get _clickable => onPress != null || onLongPress != null;

  /// 是否含有标题
  bool get hasTitle => titleWidget != null || title != null;

  @override
  Widget build(BuildContext context) {
    final children = [
      DSRow(
        styles: _contentContainerStyles,
        children: [
          if (leftIconWidget != null || leftIcon != null) renderLeftIcon(),
          if (hasTitle) renderTitle(),
          if (valueWidget != null || value != null) renderValue(),
          if (rightIconWidget != null ||
              rightIcon != null ||
              arrowDirection != null)
            renderRightIcon(),
        ],
      ),
      if (!center && (labelWidget != null || label != null)) renderLabel(),
      if (border) const DSDivider()
    ];
    if (_clickable) {
      return DSTouchable(
        styles: _containerStyles,
        activeOpacity: 1,
        underlayColor: themeConfig.components.cellActiveColor,
        onPress: onPress,
        onLongPress: onLongPress,
        children: children,
      );
    }
    return DSView(
      styles: _containerStyles,
      children: children,
    );
  }

  /// 单元格左侧图标
  Widget renderLeftIcon() {
    return DSView(
      styles: _leftIconContainerStyles,
      children: [
        if (leftIconWidget != null)
          leftIconWidget!
        else if (leftIcon != null)
          DSIcon(
            leftIcon!,
            size: themeConfig.components.cellIconSize,
            color: themeConfig.components.cellTextColor,
          ),
      ],
    );
  }

  /// 右侧方向图标
  IconData get arrowIconData {
    switch (arrowDirection!) {
      case CellArrowDirection.left:
        return DSIcons.arrowLeft;
      case CellArrowDirection.right:
        return DSIcons.arrow;
      case CellArrowDirection.up:
        return DSIcons.arrowUp;
      case CellArrowDirection.down:
        return DSIcons.arrowDown;
    }
  }

  /// 单元格左侧图标
  Widget renderRightIcon() {
    return DSView(
      styles: _rightIconContainerStyles,
      children: [
        if (rightIconWidget != null)
          rightIconWidget!
        else if (rightIcon != null)
          DSIcon(
            rightIcon!,
            size: themeConfig.components.cellIconSize,
            color: themeConfig.components.cellRightIconColor,
          )
        else if (arrowDirection != null)
          DSIcon(
            arrowIconData,
            size: themeConfig.components.cellIconSize,
            color: themeConfig.components.cellRightIconColor,
          )
      ],
    );
  }

  /// 单元格左侧标题
  Widget renderTitle() {
    return DSCol(
      styles: _titleContainerStyles,
      children: [
        if (titleWidget != null)
          titleWidget!
        else if (title != null)
          DSTextView(
            text: title,
            styles: _titleStyles,
          ),
        if (center && (labelWidget != null || label != null)) renderLabel(),
      ],
    );
  }

  /// 单元格右侧内容
  Widget renderValue() {
    return DSCol(
      styles: _valueContainerStyles,
      children: [
        if (valueWidget != null)
          valueWidget!
        else if (value != null)
          DSTextView(
            text: value,
            styles: _valueStyles,
          ),
      ],
    );
  }

  /// 单元格描述信息
  Widget renderLabel() {
    return DSView(
      styles: _labelContainerStyles,
      children: [
        if (labelWidget != null)
          labelWidget!
        else if (label != null)
          DSTextView(
            text: label,
            styles: _labelStyles,
          ),
      ],
    );
  }
}
