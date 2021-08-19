import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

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
      return BorderRadius.circular(DSCommonStyles.borderMd);
    } else if (widget.isShowTopBorder!) {
      return const BorderRadius.vertical(top: Radius.circular(16));
    } else if (widget.isShowBottomBorder!) {
      return const BorderRadius.vertical(bottom: Radius.circular(16));
    } else {
      return const BorderRadius.vertical();
    }
  }

  /// 获取外层容器向上的距离
  EdgeInsets getMarginTop() {
    return widget.isShowMarginTop!
        ? EdgeInsets.only(top: DSCommonStyles.spacingMd)
        : const EdgeInsets.only();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: getMarginTop(),
      padding: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingMd),
      child: Container(
          decoration: BoxDecoration(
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
      padding: EdgeInsets.all(DSCommonStyles.spacingMd),
      child: DSText(
        data: widget.title,
        style: const TextStyle(fontWeight: FontWeight.w500),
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
        style: ButtonStyle(
          overlayColor: MaterialStateProperty.all(DSColors.black26),
        ),
        child: Container(
          padding: EdgeInsets.all(DSCommonStyles.spacingMd),
          child: Row(
            children: [
              DSText(
                data: widget.subName,
                style: const TextStyle(color: Color(0xff858C96)),
              ),
              const Icon(Icons.arrow_forward_ios,
                  size: 14, color: Color(0xff858C96)),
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
          padding: EdgeInsets.only(bottom: DSCommonStyles.spacingMd),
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
