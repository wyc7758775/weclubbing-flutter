

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/checkbox/checkbox.dart';
import 'package:weclubbing/design_widgets/checkbox/checkbox_group.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/layout/col.dart';
import 'package:weclubbing/design_widgets/layout/row.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetCheckboxExample)
class ToastExample extends GetView<dynamic> {

  DSViewStyles _titleContainerStyle = DSViewStyles(
    height: 50,
    justifyContent: DSViewStylesJustifyContent.center,
  );

  DSViewStyles _rowStyle = DSViewStyles(
    display: DSViewStylesDisplay.flex,
    flexDirection: DSViewStylesFlexDirection.row
  );

  DSTextViewStyles _titleStyle = DSTextViewStyles(
      color: Color(0xff999999)
  );

  GlobalKey<DSCheckboxGroupState> _checkboxGroupKye = GlobalKey();

  bool temp = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            DSView(
              styles: _titleContainerStyle,
              children: [
                DSTextView(
                  text: "基础用法",
                  styles: _titleStyle,
                )
              ],
            ),
            DSCheckbox(
              text: "复选框",
              checkboxDirection: DSCheckboxDirection.right,
              styles: DSViewStyles(
                backgroundColor: Colors.blue,
              ),
            ),
            DSView(
              styles: _titleContainerStyle,
              children: [
                DSTextView(
                  text: "禁用状态",
                  styles: DSTextViewStyles(
                      color: Color(0xff999999)
                  ),
                )
              ],
            ),
            DSCheckbox(
              enable: false,
              text: "复选框",
            ),
            DSCheckbox(
              check: true,
              enable: false,
              text: "复选框",
            ),
            DSView(
              styles: _titleContainerStyle,
              children: [
                DSTextView(
                  text: "自定义形状",
                  styles: _titleStyle,
                )
              ],
            ),
            DSCheckbox(
              check: true,
              shape: DSCheckboxShape.square,
              text: "自定义形状",
            ),
            DSView(
              styles: _titleContainerStyle,
              children: [
                DSTextView(
                  text: "自定义颜色",
                  styles: _titleStyle,
                )
              ],
            ),
            DSCheckbox(
              check: true,
              text: "自定义颜色",
              checkColor: Colors.red,
              normalColor: Colors.blue,
            ),
            DSView(
              styles: _titleContainerStyle,
              children: [
                DSTextView(
                  text: "自定义大小",
                  styles: _titleStyle,
                )
              ],
            ),
            DSCheckbox(
              check: true,
              text: "自定义大小",
              iconSize: 30,
            ),
            DSView(
              styles: _titleContainerStyle,
              children: [
                DSTextView(
                  text: "自定义图标",
                  styles: _titleStyle,
                )
              ],
            ),
            DSCheckbox(
              check: true,
              text: "自定义图标",
              iconSize: 30,
              checkIcon: DSIcon(DSIcons.balancePay,size: 20,),
              normalIcon: DSIcon(DSIcons.friends,size: 20,),
            ),
            DSView(
              styles: _titleContainerStyle,
              children: [
                DSTextView(
                  text: "禁用文本点击",
                  styles: _titleStyle,
                )
              ],
            ),
            DSCheckbox(
              check: true,
              text: "复选框",
              labelDisabled: false,
            ),
            DSView(
              styles: _titleContainerStyle,
              children: [
                DSTextView(
                  text: "复选框组",
                  styles: _titleStyle,
                )
              ],
            ),
            DSCheckboxGroup(
              checkedColor: Colors.red,
              iconSize: 30,
              direction: DSCheckboxGroupDirection.horizontal,
              children: [
                DSCheckbox(
                  check: true,
                  text: "复选框",
                ),
                DSCheckbox(
                  check: true,
                  text: "复选框",
                ),
                DSCheckbox(
                  check: true,
                  text: "复选框",
                ),
                DSCheckbox(
                  check: true,
                  text: "复选框",
                ),
                DSCheckbox(
                  check: true,
                  text: "复选框",
                ),
                DSCheckbox(
                  check: true,
                  text: "复选框",
                ),
              ],
            ),
            DSView(
              styles: _titleContainerStyle,
              children: [
                DSTextView(
                  text: "复选框组",
                  styles: _titleStyle,
                )
              ],
            ),
            DSCheckboxGroup(
              max: 3,
              checkedColor: Colors.red,
              iconSize: 30,
              direction: DSCheckboxGroupDirection.vertical,
              children: [
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
              ],
            ),
            DSView(
              styles: _titleContainerStyle,
              children: [
                DSTextView(
                  text: "全选与反选",
                  styles: _titleStyle,
                )
              ],
            ),
            DSCheckboxGroup(
              key: _checkboxGroupKye,
              iconSize: 20,
              direction: DSCheckboxGroupDirection.horizontal,
              children: [
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
              ],
            ),
            DSView(
              styles: _rowStyle,
              children: [
                DSTouchable(
                  onPress: (){
//                    _checkboxGroupKye.currentState?.selectAll();
                  },
                  child: DSView(
                    styles: DSViewStyles(width: 60,height: 50,backgroundColor: Colors.blue,borderRadius: 3,justifyContent: DSViewStylesJustifyContent.center,display: DSViewStylesDisplay.flex,alignItems: DSViewStylesAlignItems.center),
                    children: [DSTextView(text: "全选",styles: DSTextViewStyles(color: Colors.white),)],
                  ),
                ),
                DSTouchable(
                  onPress: (){
//                    _checkboxGroupKye.currentState?.selectInvert();
                  },
                  child: DSView(
                    styles: DSViewStyles(width: 60,height: 50,backgroundColor: Colors.blue,borderRadius: 3,justifyContent: DSViewStylesJustifyContent.center,display: DSViewStylesDisplay.flex,alignItems: DSViewStylesAlignItems.center,marginLeft: 10),
                    children: [DSTextView(text: "反选",styles: DSTextViewStyles(color: Colors.white),)],
                  ),
                )
              ],
            ),
            DSView(
              styles: _titleContainerStyle,
              children: [
                DSTextView(
                  text: "横向固定数量",
                  styles: _titleStyle,
                )
              ],
            ),
            DSCheckboxGroup(
              iconSize: 20,
              colNum: 3,
              direction: DSCheckboxGroupDirection.horizontal,
              justify: DSViewStylesJustifyContent.spaceAround,
              children: [
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
                DSCheckbox(
                  text: "复选框",
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }

}
