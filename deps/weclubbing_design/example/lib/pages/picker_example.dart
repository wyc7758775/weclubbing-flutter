import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetPickerExample,
)
class PickerExample extends StatefulWidget {
  @override
  _PickerExampleState createState() => _PickerExampleState();
}

///
class _PickerExampleState extends State<PickerExample>
    with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const DSNavBar(titleText: 'Picker 选择器'),
      body: SingleChildScrollView(
        child: Column(children: renderExample()),
      ),
    );
  }

  ///
  List<Widget> renderExample() {
    final data = [
      [
        DSPickerDataItem(name: "0", value: "0"),
        DSPickerDataItem(name: "1", value: "1"),
        DSPickerDataItem(name: "2", value: "2"),
        DSPickerDataItem(name: "3", value: "3"),
      ],
      [
        DSPickerDataItem(name: "0", value: "0"),
        DSPickerDataItem(name: "1", value: "1"),
        DSPickerDataItem(name: "2", value: "2"),
        DSPickerDataItem(name: "3", value: "3"),
      ],
    ];
    final cascadeData = [
      DSPickerCascadeDataItem(
        name: "a",
        value: "a",
        children: [
          DSPickerCascadeDataItem(
            name: "aa",
            value: "aa",
            children: [
              DSPickerCascadeDataItem(name: "aaa", value: "aaa"),
              DSPickerCascadeDataItem(name: "aab", value: "aab"),
              DSPickerCascadeDataItem(name: "aac", value: "aac"),
            ],
          ),
          DSPickerCascadeDataItem(
            name: "ab",
            value: "ab",
            children: [
              DSPickerCascadeDataItem(name: "aba", value: "aba"),
              DSPickerCascadeDataItem(name: "abb", value: "abb"),
              DSPickerCascadeDataItem(name: "abc", value: "abc"),
            ],
          ),
          DSPickerCascadeDataItem(
            name: "ac",
            value: "ac",
            children: [
              DSPickerCascadeDataItem(name: "aca", value: "aca"),
              DSPickerCascadeDataItem(name: "acb", value: "acb"),
              DSPickerCascadeDataItem(name: "acc", value: "acc"),
            ],
          ),
        ],
      ),
      DSPickerCascadeDataItem(
        name: "b",
        value: "b",
        children: [
          DSPickerCascadeDataItem(
            name: "ba",
            value: "ba",
            children: [
              DSPickerCascadeDataItem(name: "baa", value: "10"),
              DSPickerCascadeDataItem(name: "bab", value: "bab"),
              DSPickerCascadeDataItem(name: "bac", value: "bac"),
            ],
          ),
          DSPickerCascadeDataItem(
            name: "bb",
            value: "bb",
            children: [
              DSPickerCascadeDataItem(name: "bba", value: "bba"),
              DSPickerCascadeDataItem(name: "bbb", value: "bbb"),
              DSPickerCascadeDataItem(name: "bbc", value: "bbc"),
            ],
          ),
          DSPickerCascadeDataItem(
            name: "bc",
            value: "bc",
            children: [
              DSPickerCascadeDataItem(name: "bca", value: "bca"),
              DSPickerCascadeDataItem(name: "bcb", value: "bcb"),
              DSPickerCascadeDataItem(name: "bcc", value: "bcc"),
            ],
          ),
        ],
      ),
      DSPickerCascadeDataItem(
        name: "c",
        value: "c",
        children: [
          DSPickerCascadeDataItem(
            name: "ca",
            value: "ca",
            children: [
              DSPickerCascadeDataItem(name: "cac", value: "cac"),
              DSPickerCascadeDataItem(name: "cab", value: "cab"),
              DSPickerCascadeDataItem(name: "cac", value: "cac"),
            ],
          ),
          DSPickerCascadeDataItem(
            name: "cb",
            value: "cb",
            children: [
              DSPickerCascadeDataItem(name: "cba", value: "cba"),
              DSPickerCascadeDataItem(name: "cbb", value: "cbb"),
              DSPickerCascadeDataItem(name: "cbc", value: "cbc"),
            ],
          ),
          DSPickerCascadeDataItem(
            name: "cc",
            value: "cc",
            children: [
              DSPickerCascadeDataItem(name: "cca", value: "cca"),
              DSPickerCascadeDataItem(name: "ccb", value: "ccb"),
              DSPickerCascadeDataItem(name: "ccc", value: "ccc"),
            ],
          ),
        ],
      ),
    ];
    return [
      const DSCellGroup(
        border: false,
        title: '基础用法',
        children: [],
      ),
      DSPicker(
        level: 2,
        data: data,
        title: "标题",
        // loading: true,
        showToolbar: true,
        defaultIndexes: const [1, 1],
      ),
      const DSCellGroup(
        border: false,
        title: '级联用法',
        children: [],
      ),
      DSPickerCascade(
        level: 3,
        data: cascadeData,
        title: "标题",
        showToolbar: true,
        defaultIndexes: const [1, 1, 1],
      ),
      DSCellGroup(
        border: false,
        title: '弹框',
        children: [
          DSCell(
            title: '基础用法',
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {
              DSPicker.show(
                level: 2,
                data: data,
                title: "标题",
                // loading: true,
                showToolbar: true,
                defaultIndexes: const [1, 1],
              );
            },
          ),
          DSCell(
            title: '级联用法',
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {
              DSPickerCascade.show(
                level: 2,
                data: cascadeData,
                title: "标题",
                // loading: true,
                showToolbar: true,
                defaultIndexes: const [1, 1],
              );
            },
          ),
        ],
      ),
    ];
  }
}
