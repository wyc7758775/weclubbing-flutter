import 'package:flutter/material.dart';

import 'checkbox.dart';
import 'checkbox_group_styles.dart';

///复选框组
class DSCheckboxGroup extends StatefulWidget {
  ///复选框组
  DSCheckboxGroup({
    Key? key,
    this.styles,
    this.checkList,
    this.max = 0,
    this.direction = Axis.vertical,
    this.disabled = true,
    this.onChanged,
    this.colNum = 1,
    this.children,
  })  : assert(children != null),
        assert((checkList ?? []).length == 0 ||
            ((children ?? []).length == (checkList ?? []).length)),
        assert(children is List<DSCheckbox>),
        super(key: key);

  ///最大可选 默认为0，不限制
  int? max;

  ///是否可用
  bool? disabled;

  ///选中状态列表
  List<bool>? checkList;

  ///子组件
  List<DSCheckbox>? children;

  ///复选框方向
  Axis direction;

  ///复选框选中状态改变回调
  Function(List<bool>?)? onChanged;

  ///每行显示数量
  int? colNum;

  ///自定义样式
  DSCheckboxGroupStyles? styles;

  DSCheckboxGroupStyles get _styles => styles ?? DSCheckboxGroupStyles();

  @override
  State<StatefulWidget> createState() {
    return DSCheckboxGroupState();
  }
}

///复选框组State
class DSCheckboxGroupState extends State<DSCheckboxGroup> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.checkList == null) {
      widget.checkList = [];
      for (final DSCheckbox checkbox in widget.children ?? []) {
        widget.checkList?.add(checkbox.value);
      }
    }

    final List<Widget> list = [];

    for (var i = 0; i < (widget.children ?? []).length; i++) {
      final DSCheckbox item = (widget.children ?? [])[i];

      item.value = (widget.checkList ?? [])[i];

      list.add(
        DSCheckbox(
          title: item.title,
          direction: item.direction,
          padding: item.padding,
          value: item.value,
          mainAxisSize: item.mainAxisSize,
          isDisable: item.isDisable,
          activeView: item.activeView,
          unActiveView: item.unActiveView,
          disableView: item.disableView,
          onChanged: (value) {
            if (value ?? false) {
              if ((widget.max ?? 0) > 0) {
                int count = 0;
                (widget.checkList ?? []).map((check) {
                  if (check) {
                    count++;
                  }
                }).toList();

                if (count >= (widget.max ?? 0)) {
                  item.value = false;
                  setState(() {});
                } else {
                  (widget.checkList ?? [])[i] = value!;
                }
              } else {
                (widget.checkList ?? [])[i] = value!;
              }
            } else {
              (widget.checkList ?? [])[i] = value!;
            }
            // (widget.checkList ?? [])[i] = value!;
            //
            widget.onChanged != null
                ? widget.onChanged!(widget.checkList)
                : null;
            // setState(() {});
          },
        ),
      );
    }

    if (widget.direction == Axis.horizontal) {
      return Wrap(
        // children: widget.children ?? [],
        children: list,
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        // children: widget.children ?? [],
        children: list,
      );
    }
  }

  // ///全选
  // void selectAll() {
  //   for (var i = 0; i < (widget.checkList ?? []).length; i++) {
  //     widget.checkList?[i] = true;
  //     widget.children?[i].value = true;
  //   }
  //   setState(() {});
  // }
  //
  // ///反选
  // void selectInvert() {
  //   for (var i = 0; i < (widget.checkList ?? []).length; i++) {
  //     widget.checkList?[i] = !(widget.checkList?[i] ?? false);
  //     widget.children?[i].value = widget.checkList![i]!;
  //   }
  //   setState(() {});
  // }
}
