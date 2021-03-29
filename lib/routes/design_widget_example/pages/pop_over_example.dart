import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/cell/cell.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/pop_over/pop_over.dart';
import 'package:weclubbing/design_widgets/pop_over/pop_over_styles.dart';
import 'package:weclubbing/design_widgets/pop_over/pop_over_theme.dart';
import 'package:weclubbing/design_widgets/popup/popup.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

///popover示例样式
mixin PopOverExampleStyles {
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
  DSTextViewStyles get titleStyle => DSTextViewStyles(color: Color(0xff999999));
}

@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetPopupOverExample)

///dropdownMenu 下拉菜单示例
class PopOverExample extends GetView<dynamic> with PopOverExampleStyles {
  GlobalKey _key1 = GlobalKey();
  GlobalKey _key2 = GlobalKey();
  GlobalKey _key4 = GlobalKey();
  GlobalKey _key5 = GlobalKey();
  GlobalKey _key6 = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: Container(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DSView(
                styles: super.titleContainerStyle,
                children: [
                  DSTextView(
                    text: "基础用法",
                    styles: super.titleStyle,
                  )
                ],
              ),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: <Widget>[
                  DSButton(
                      key: _key1,
                      text: "浅色风格",
                      type: DSButtonType.success,
                      onPress: () {
                        DSPopOver().show(
                            target: _key1,
                            position: DSPopOverArrowPosition.bottomLeft,
                            styles: DSPopOverStyles(
                                theme: DSPopOverTheme(
//                            style: PaintingStyle.stroke,
                                    borderColor: Colors.blue)),
                            options: [
                              DSPopOverOptions(title: "选项1"),
                              DSPopOverOptions(title: "选项2"),
                              DSPopOverOptions(title: "选项3"),
                            ]);
                      }),
                  DSButton(
                      key: _key2,
                      type: DSButtonType.success,
                      text: "深色风格",
                      onPress: () {
                        DSPopOver().show(
                            target: _key2,
                            position: DSPopOverArrowPosition.bottomLeft,
                            colorTheme: DSPopOverColorTheme.dark,
                            styles: DSPopOverStyles(
                                theme: DSPopOverTheme(
//                            style: PaintingStyle.stroke,
                                    borderColor: Colors.blue)),
                            options: [
                              DSPopOverOptions(title: "选项1"),
                              DSPopOverOptions(title: "选项2"),
                              DSPopOverOptions(title: "选项3"),
                            ]);
                      }),
                ],
              ),
              DSView(
                styles: super.titleContainerStyle,
                children: [
                  DSTextView(
                    text: "弹出位置",
                    styles: super.titleStyle,
                  )
                ],
              ),
              DSCell(
                title: "选择弹出位置",
                rightIcon: DSIcons.arrow,
                onPress: () {
                  DSPopup.show(
                      child: BottomView(), position: DSPopupPosition.bottom);
                },
              ),
              DSView(
                styles: super.titleContainerStyle,
                children: [
                  DSTextView(
                    text: "选项配置",
                    styles: super.titleStyle,
                  )
                ],
              ),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: <Widget>[
                  DSButton(
                      key: _key4,
                      text: "展示图标",
                      type: DSButtonType.success,
                      onPress: () {
                        DSPopOver().show(
                            target: _key4,
                            useOverlay: false,
                            position: DSPopOverArrowPosition.bottomLeft,
                            styles: DSPopOverStyles(
                                theme: DSPopOverTheme(
//                            style: PaintingStyle.stroke,
                                    borderColor: Colors.blue)),
                            options: [
                              DSPopOverOptions(
                                  title: "选项1", icon: DSIcons.discount),
                              DSPopOverOptions(
                                  title: "选项2", icon: DSIcons.discount),
                              DSPopOverOptions(
                                  title: "选项3", icon: DSIcons.discount),
                            ]);
                      }),
                  DSButton(
                      key: _key5,
                      type: DSButtonType.success,
                      text: "禁用选项",
                      onPress: () {
                        DSPopOver().show(
                            target: _key5,
                            useOverlay: false,
                            position: DSPopOverArrowPosition.bottomLeft,
                            colorTheme: DSPopOverColorTheme.dark,
                            styles: DSPopOverStyles(
                                theme: DSPopOverTheme(
//                            style: PaintingStyle.stroke,
                                    borderColor: Colors.blue)),
                            options: [
                              DSPopOverOptions(
                                  title: "选项1", icon: DSIcons.discount),
                              DSPopOverOptions(
                                  title: "选项2", icon: DSIcons.discount),
                              DSPopOverOptions(
                                  title: "选项3", icon: DSIcons.discount),
                            ]);
                      }),
                ],
              ),
              DSView(
                styles: super.titleContainerStyle,
                children: [
                  DSTextView(
                    text: "自定义内容",
                    styles: super.titleStyle,
                  )
                ],
              ),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: <Widget>[
                  DSButton(
                      key: _key6,
                      text: "自定义内容",
                      type: DSButtonType.success,
                      onPress: () {
                        DSPopOver().show(
                            target: _key6,
                            useOverlay: false,
                            position: DSPopOverArrowPosition.bottomLeft,
                            styles: DSPopOverStyles(
                                theme: DSPopOverTheme(
//                            style: PaintingStyle.stroke,
                                    borderColor: Colors.blue)),
                            view: Container(
                              child: Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: <Widget>[
                                  DSIcon(DSIcons.alipay),
                                  DSIcon(DSIcons.alipay),
                                  DSIcon(DSIcons.alipay),
                                  DSIcon(DSIcons.alipay),
                                ],
                              ),
                            ));
                      }),
                ],
              ),
            ],
          ),
        ));
  }
}

class BottomView extends StatefulWidget {
  @override
  _BottomViewState createState() => _BottomViewState();
}

class _BottomViewState extends State<BottomView> {
  List<Map<String, Object>> dataList = [
    {"title": "topCenter", "position": DSPopOverArrowPosition.topCenter},
    {"title": "topLeft", "position": DSPopOverArrowPosition.topLeft},
    {"title": "topRight", "position": DSPopOverArrowPosition.topRight},
    {"title": "leftCenter", "position": DSPopOverArrowPosition.leftCenter},
    {"title": "leftTop", "position": DSPopOverArrowPosition.leftTop},
    {"title": "leftBottom", "position": DSPopOverArrowPosition.leftBottom},
    {"title": "rightCenter", "position": DSPopOverArrowPosition.rightCenter},
    {"title": "rightTop", "position": DSPopOverArrowPosition.rightTop},
    {"title": "rightBottom", "position": DSPopOverArrowPosition.rightBottom},
    {"title": "bottomCenter", "position": DSPopOverArrowPosition.bottomCenter},
    {"title": "bottomLeft", "position": DSPopOverArrowPosition.bottomLeft},
    {"title": "bottomRight", "position": DSPopOverArrowPosition.bottomRight},
  ];

  final GlobalKey _key3 = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return DSView(
      styles: DSViewStyles(
          borderRadius: 20,
          height: 800,
          backgroundColor: Colors.white,
          flexDirection: DSViewStylesFlexDirection.column),
      children: [
        DSView(
          styles: DSViewStyles(
              height: 500,
              justifyContent: DSViewStylesJustifyContent.center,
              alignItems: DSViewStylesAlignItems.center),
          children: [
            DSTouchable(
              child: DSView(
                key: _key3,
                styles: DSViewStyles(
                    width: 100,
                    height: 100,
                    borderRadius: 10,
                    backgroundColor: Colors.blue),
              ),
            )
          ],
        ),
        Expanded(
            child: ListView.builder(
                itemCount: dataList.length,
                itemBuilder: (context, index) {
                  return DSTouchable(
                    onPress: () {
                      DSPopOver().show(
                          colorTheme: DSPopOverColorTheme.dark,
                          target: _key3,
                          useOverlay: true,
                          position: dataList[index]["position"]
                              as DSPopOverArrowPosition,
                          styles: DSPopOverStyles(
                              theme: DSPopOverTheme(
//                            style: PaintingStyle.stroke,
                                  borderColor: Colors.blue)),
                          options: [
                            DSPopOverOptions(
                                title: "选项1", icon: DSIcons.discount),
                            DSPopOverOptions(
                                title: "选项2", icon: DSIcons.discount),
                          ]);
                    },
                    child: DSView(
                      styles: DSViewStyles(
                          width: MediaQuery.of(context).size.width,
                          height: 45,
                          borderBottomColor: Colors.grey,
                          borderBottomWidth: 1,
                          justifyContent: DSViewStylesJustifyContent.center,
                          alignItems: DSViewStylesAlignItems.center,
                          justifyContentSize:
                              DSViewStylesJustifyContentSize.max),
                      children: [
                        DSTextView(
                          text: dataList[index]["title"].toString(),
                        )
                      ],
                    ),
                  );
                }))
      ],
    );
  }
}
