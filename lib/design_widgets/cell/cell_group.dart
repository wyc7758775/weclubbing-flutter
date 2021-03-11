import 'package:flutter/material.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/theme/theme_config.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 单元格组
class CellGroup extends GetView<ThemeController> {
  /// 构造
  const CellGroup({
    Key? key,
    this.title,
    this.border = true,
    this.children,
    this.containerStyles,
    this.titleContainerStyles,
    this.titleStyles,
  }) : super(key: key);

  /// 分组标题
  final String? title;

  /// 是否显示外边框
  final bool? border;

  /// 分组外层样式
  final DSViewStyles? containerStyles;

  /// 分组标题外层样式
  final DSViewStyles? titleContainerStyles;

  /// 分组标题样式
  final DSTextViewStyles? titleStyles;

  /// 默认插槽
  final List<Widget>? children;

  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value!.customTheme.themeConfig;

  DSViewStyles get _containerBorderStyles => DSViewStyles(
        borderColor: themeConfig.base.borderColor,
        borderTopWidth: themeConfig.base.borderWidthHairline,
        borderBottomWidth: themeConfig.base.borderWidthHairline,
      ).merge(containerStyles);

  DSViewStyles get _containerStyles => DSViewStyles(
        backgroundColor: themeConfig.base.backgroundColor,
      )
          .merge(border ?? true ? _containerBorderStyles : null)
          .merge(containerStyles);

  /// 分组标题
  Widget renderTitle() {
    return DSRow(
      styles: titleContainerStyles,
      children: [
        DSTextView(
          text: title,
          styles: titleStyles,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return DSView(
      children: [
        if (title != null) renderTitle(),
        DSView(
          styles: _containerStyles,
          children: children,
        ),
      ],
    );
    //   return Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: <Widget>[
    //       title != null
    //           ? Padding(
    //               padding: Style.cellGroupTitlePadding,
    //               child: Text(title,
    //                   style: TextStyle(
    //                       fontSize: Style.cellGroupTitleFontSize,
    //                       color: Colors.grey)),
    //             )
    //           : Container(),
    //       Container(
    //         decoration: decoration ??
    //             BoxDecoration(
    //                 border: border
    //                     ? Border(
    //                         top: BorderSide(
    //                             width: Style.borderWidthBase,
    //                             color: Style.cellBorderColor),
    //                         bottom: BorderSide(
    //                             width: Style.borderWidthBase,
    //                             color: Style.cellBorderColor),
    //                       )
    //                     : null,
    //                 color: Colors.white),
    //         child: Column(
    //           children: buildItems(children),
    //         ),
    //       )
    //     ],
    //   );
  }
}
