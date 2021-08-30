import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetGridExample,
)
class GridExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const DSNavBar(titleText: 'Grid 宫格'),
      body: SingleChildScrollView(
        child: Column(children: renderExample()),
      ),
    );
  }

  ///
  List<Widget> renderExample() {
    return [
      const DSCellGroup(
        title: '基础用法',
        children: [],
      ),
      DSGrid(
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
        ],
      ),
      const DSCellGroup(
        title: '可点击',
        children: [],
      ),
      DSGrid(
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
        ],
      ),
      const DSCellGroup(
        title: '自定义列数',
        children: [],
      ),
      DSGrid(
        columnNum: 3,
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
        ],
      ),
      const DSCellGroup(
        title: '自定义列数',
        children: [],
      ),
      DSGrid(
        gutter: 10,
        columnNum: 3,
        children: [
          DSGridItem(
            onPress: handlePress,
            onLongPress: handleLongPress,
            child: DSImage.network(
              "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg",
            ),
          ),
          DSGridItem(
            onPress: handlePress,
            onLongPress: handleLongPress,
            child: DSImage.network(
              "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg",
            ),
          ),
          DSGridItem(
            onPress: handlePress,
            onLongPress: handleLongPress,
            child: DSImage.network(
              "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg",
            ),
          ),
        ],
      ),
      const DSCellGroup(
        title: '正方形格子',
        children: [],
      ),
      DSGrid(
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
      ),
      const DSCellGroup(
        title: '格子间距',
        children: [],
      ),
      DSGrid(
        gutter: 10,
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
      ),
      const DSCellGroup(
        title: '横排',
        children: [],
      ),
      DSGrid(
        columnNum: 2,
        contentDirection: Axis.horizontal,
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
        ],
      ),
      const DSCellGroup(
        title: '滚动',
        children: [],
      ),
      DSGrid(
        scrollable: true,
        children: List<DSGridItem>.filled(
          20,
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
            onPress: handlePress,
            onLongPress: handleLongPress,
          ),
        ),
      ),
    ];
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
