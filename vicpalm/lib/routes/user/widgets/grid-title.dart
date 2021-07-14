import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';

/// 工作台方块的样式
class GridHasTitle extends StatelessWidget {
  /// 构造
  const GridHasTitle(
      {Key? key,
      this.title = '标题',
      this.subName,
      this.girdChildrens = const <DSGridItem>[]})
      : super(key: key);

  /// grid item的数据
  final List<DSGridItem>? girdChildrens;

  /// 标题
  final String? title;

  /// 副标题
  final String? subName;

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
            children: [titleView(context), gridView(context)],
          )),
    );
  }

  /// 标题栏和标题导航栏
  Widget titleView(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(DSCommonStyles.spacingMd),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [titleWidget(context), navSubName(context)],
      ),
    );
  }

  /// grid标题
  Widget titleWidget(BuildContext context) {
    return DSText(
      data: title,
      style: TextStyle(
          fontWeight: FontWeight.w500, fontSize: DSCommonStyles.fontSizeTabs),
    );
  }

  /// grid标题导航
  Widget navSubName(BuildContext context) {
    return DSTouchable(
        onPress: handlePress,
        child: Row(
          children: [
            DSText(
              data: subName ?? '副标题',
              style: const TextStyle(color: Color(0x858C96ff)),
            ),
            const Icon(Icons.arrow_forward_ios,
                size: 14, color: Color(0x858C96ff)),
          ],
        ));
  }

  ///
  List<DSGridItem> renderMyStore() {
    return [
      DSGridItem(
        text: "文字",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
        onLongPress: handleLongPress,
      ),
      DSGridItem(
        text: "文字",
        icon: DSIcons.photoO,
        onPress: handlePress,
        onLongPress: handleLongPress,
      ),
      DSGridItem(
        text: "文字",
        icon: DSIcons.photoO,
        onPress: handlePress,
        onLongPress: handleLongPress,
      ),
      DSGridItem(
        text: "文字",
        icon: DSIcons.photoO,
        onPress: handlePress,
        onLongPress: handleLongPress,
      ),
      DSGridItem(
        text: "文字",
        icon: DSIcons.photoO,
        onPress: handlePress,
        onLongPress: handleLongPress,
      ),
      DSGridItem(
        text: "文字",
        badge: "Hot",
        icon: DSIcons.photoO,
        onPress: handlePress,
        onLongPress: handleLongPress,
      ),
      DSGridItem(
        text: "文字",
        dot: true,
        icon: DSIcons.photoO,
        onPress: handlePress,
        onLongPress: handleLongPress,
      ),
    ];
  }

  /// Grid宫格
  Widget gridView(BuildContext context) {
    return DSGrid(
      square: true,
      children: renderMyStore(),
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
