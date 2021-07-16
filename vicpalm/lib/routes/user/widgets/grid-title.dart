import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';

/// 有标题的再简单封装Grid
class GridHasTitle extends StatefulWidget {
  /// 构造
  const GridHasTitle({
    Key? key,
    this.title = '标题',
    this.subName,
    this.columnNum = 4,
    this.children = const <DSGridItem>[],
  }) : super(key: key);

  /// grid 列表数据
  final List<DSGridItem> children;

  /// 标题
  final String? title;

  /// 副标题
  final String? subName;

  /// 几列表
  final int columnNum;

  @override
  _GridHasTitleState createState() => _GridHasTitleState();
}

class _GridHasTitleState extends State<GridHasTitle> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: DSCommonStyles.spcingLg),
      padding: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingMd),
      child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(DSCommonStyles.borderMd),
          ),
          clipBehavior: Clip.hardEdge,
          child: Column(
            children: [buildTitle(context), buildGrid(context)],
          )),
    );
  }

  /// 标题栏和标题导航栏
  Widget buildTitle(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(DSCommonStyles.spacingMd),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [titleWidget(context), subNameWidget(context)],
      ),
    );
  }

  /// grid标题
  Widget titleWidget(BuildContext context) {
    return DSText(
      data: widget.title,
      style: TextStyle(
          fontWeight: FontWeight.w500, fontSize: DSCommonStyles.fontSizeTabs),
    );
  }

  /// grid标题导航
  Widget subNameWidget(BuildContext context) {
    if (widget.subName == null) {
      return Container();
    }
    return DSTouchable(
        onPress: handlePress,
        child: Row(
          children: [
            DSText(
              data: widget.subName,
              style: const TextStyle(color: Color(0x858C96ff)),
            ),
            const Icon(Icons.arrow_forward_ios,
                size: 14, color: Color(0x858C96ff)),
          ],
        ));
  }

  /// Grid宫格
  Widget buildGrid(BuildContext context) {
    if (widget.children.isEmpty) {
      return const SizedBox.shrink();
    }
    final _children = [...widget.children];
    // final _children = renderMyStore();
    return DSGrid(
      // square: true,
      columnNum: widget.columnNum,
      children: _children,
    );
  }

  /// 点击
  void handlePress([String e = '']) {
    // ignore: avoid_print
    print(e);
  }

  /// 长按
  void handleLongPress() {
    // ignore: avoid_print
    print('long press');
  }
}
