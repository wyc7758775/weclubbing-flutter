import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 有标题的再简单封装Grid
class GridHasTitle extends StatefulWidget {
  /// 构造
  const GridHasTitle(
      {Key? key,
      this.title,
      this.subName,
      this.columnNum = 4,
      this.children = const <DSGridItem>[],
      this.customChildren,
      this.handlePressSubName,
      this.isShowMarginTop = true,
      this.isShowBottomBorder = true,
      this.isShowTopBorder = true})
      : super(key: key);

  /// grid 列表数据
  final List<DSGridItem> children;

  /// 标题
  final String? title;

  /// 副标题
  final String? subName;

  /// 几列表
  final int columnNum;

  /// 自定义下半部分的icon
  final Widget? customChildren;

  /// 是否展示上边距
  final bool? isShowMarginTop;

  /// 是否显示下边距圆角
  final bool? isShowBottomBorder;

  /// 是否显示上边框圆角
  final bool? isShowTopBorder;

  /// 右边导航按钮事件
  final Function? handlePressSubName;

  @override
  _GridHasTitleState createState() => _GridHasTitleState();
}

// todo 这里写得过于垃圾，目的主要出于熟悉属性flutter的api，暂时还不知道怎么更好的使用
class _GridHasTitleState extends State<GridHasTitle> {
  /// 获取外层容器的圆角
  BorderRadius getBorderRadius() {
    if (widget.isShowBottomBorder! && widget.isShowTopBorder!) {
      return BorderRadius.circular(16);
    } else if (widget.isShowTopBorder!) {
      return const BorderRadius.vertical(top: Radius.circular(16));
    } else if (widget.isShowBottomBorder!) {
      return const BorderRadius.vertical(bottom: Radius.circular(16));
    } else {
      return const BorderRadius.vertical();
    }
  }

  /// 获取外层容器向上的距离
  EdgeInsets getMarginTop(BuildContext context) {
    return widget.isShowMarginTop!
        ? EdgeInsets.only(top: context.wbSize.s12)
        : const EdgeInsets.only();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: getMarginTop(context),
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s16),
      child: Container(
          decoration: BoxDecoration(
            color: context.color_white,
            borderRadius: getBorderRadius(),
          ),
          clipBehavior: Clip.hardEdge,
          child: Column(
            children: [buildTitle(context), buildGrid(context)],
          )),
    );
  }

  /// 标题栏和标题导航栏
  Widget buildTitle(BuildContext context) {
    if (widget.title == null) {
      return const SizedBox.shrink();
    }
    return Container(
      color: DSColors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [titleWidget(context), subNameWidget(context)],
      ),
    );
  }

  /// grid标题
  Widget titleWidget(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(context.wbSize.s16, context.wbSize.s16, context.wbSize.s16, 0),
      child: Text(
        widget.title ?? "",
        style: context.t15.fw600.color_27292b(context),
      ),
    );
  }

  /// grid标题导航
  Widget subNameWidget(BuildContext context) {
    if (widget.subName == null) {
      return const SizedBox.shrink();
    }
    return DSTouchable(
        onPress: handlePress,
        child: Container(
          padding: EdgeInsets.fromLTRB(context.wbSize.s16, context.wbSize.s16, context.wbSize.s16, 0),
          child: Row(
            children: [
              Text(
                widget.subName!,
                style: context.t15.color_858c96(context),
              ),
              Icon(Icons.arrow_forward_ios,
                  size: context.wbSize.iconSize12, color: context.color_858c96),
            ],
          ),
        ));
  }

  /// Grid宫格
  Widget buildGrid(BuildContext context) {
    if (widget.children.isEmpty) {
      if (widget.customChildren == null) {
        return const SizedBox.shrink();
      } else {
        return Container(
          color: Colors.white,
          padding: EdgeInsets.only(bottom: context.wbSize.s16),
          child: widget.customChildren,
        );
      }
    }
    final _children = [...widget.children];
    return DSGrid(
      // square: true,
      columnNum: widget.columnNum,
      children: _children,
    );
  }

  /// 点击
  void handlePress([String e = '']) {
    // ignore: avoid_print
    if (widget.handlePressSubName != null) {
      widget.handlePressSubName!();
    }
  }

  /// 长按
  void handleLongPress() {
    // ignore: avoid_print
    print('long press');
  }
}
