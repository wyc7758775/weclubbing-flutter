import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';

/// 工作台方块的样式
class GridHasTitle extends StatelessWidget {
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
        children: [title(context), navSubName(context)],
      ),
    );
  }

  /// grid标题
  Widget title(BuildContext context) {
    return DSText(
      data: '我的店铺',
      style: TextStyle(
          fontWeight: FontWeight.w500, fontSize: DSCommonStyles.fontSizeTabs),
    );
  }

  /// grid标题导航
  Widget navSubName(BuildContext context) {
    return DSTouchable(
        onPress: handlePress,
        child: Row(
          children: const [
            DSText(
              data: '进入主页',
              style: TextStyle(color: Color(0x858C96ff)),
            ),
            Icon(Icons.arrow_forward_ios, size: 14, color: Color(0x858C96ff)),
          ],
        ));
  }

  /// Grid宫格
  Widget gridView(BuildContext context) {
    return DSGrid(
      square: true,
      children: [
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
      ],
    );
  }

  /// 点击
  void handlePress() {
    // ignore: avoid_print
    print('press');
  }

  /// 长按
  void handleLongPress() {
    // ignore: avoid_print
    print('long press');
  }
}
