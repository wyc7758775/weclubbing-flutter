
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

///cascaded 示例样式
mixin CascadedExampleStyles {
  ///标题容器样式
  DSViewStyles get titleContainerStyle => DSViewStyles(
    height: 50,
    flexDirection: DSViewStylesFlexDirection.row,
    alignItems: DSViewStylesAlignItems.center,
  );

  ///居中行样式
  DSViewStyles get rowStyle => DSViewStyles(
      display: DSViewStylesDisplay.flex,
      flexDirection: DSViewStylesFlexDirection.row);

  ///标题样式
  DSTextViewStyles get titleStyle => DSTextViewStyles(color: const Color(0xff999999));
}

@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetCascadedExample)

///cascaded 级联选择示例
class CascadedExample extends GetView<dynamic> with CascadedExampleStyles {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const DSNavBar(
          title: 'cascaded 级联',
          leftArrow: true,
          safeAreaInsetTop: true,
        ),
        body: Container(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              DSCellGroup(
                title: '基础用法',
                styles: DSCellGroupStyles(
                    containerStyles:
                    DSViewStyles(margin: 0, backgroundColor: Colors.white)),
                children: [
                  DSCell(
                    title: '地区',
                    value: '请选择',
                    arrowDirection: CellArrowDirection.right,
                    onPress: () {
                      _cellClick(0);
                    },
                  ),
                ],
              ),
              DSCellGroup(
                title: '自定义颜色',
                styles: DSCellGroupStyles(
                    containerStyles:
                    DSViewStyles(margin: 0, backgroundColor: Colors.white)),
                children: [
                  DSCell(
                    title: '地区',
                    value: '请选择',
                    arrowDirection: CellArrowDirection.right,
                    onPress: () {
                    },
                  ),
                ],
              ),
              DSCellGroup(
                title: '异步加载选项',
                styles: DSCellGroupStyles(
                    containerStyles:
                    DSViewStyles(margin: 0, backgroundColor: Colors.white)),
                children: [
                  DSCell(
                    title: '地区',
                    value: '请选择',
                    arrowDirection: CellArrowDirection.right,
                    onPress: () {
                    },
                  ),
                ],
              ),
              DSCellGroup(
                title: '自定义字段名',
                styles: DSCellGroupStyles(
                    containerStyles:
                    DSViewStyles(margin: 0, backgroundColor: Colors.white)),
                children: [
                  DSCell(
                    title: '地区',
                    value: '请选择',
                    arrowDirection: CellArrowDirection.right,
                    onPress: () {
                    },
                  ),
                ],
              ),
            ],
          ),
        ));
  }

  void _cellClick(int tag) {
    switch (tag) {
      case 0:
        DSCascaded.show(title: "请选择",placeholder: "请选择地区",options: [
          DSCascadedOption(name: "选项1",placeholder: "提示1",),
          DSCascadedOption(name: "选项2",placeholder: "提示2",),
          DSCascadedOption(name: "选项3",placeholder: "提示3",),
        ]);
        break;
      case 1:
        break;
      case 2:
        break;
      case 3:
        break;
      case 4:
        break;
    }
  }
}