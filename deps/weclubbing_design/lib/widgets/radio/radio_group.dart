import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';

import 'radio.dart';

///复选框组
class DSRadioGroup extends StatefulWidget {
  ///复选框组
  DSRadioGroup({
    Key? key,
    this.direction = Axis.vertical,
    this.labelDirection = CheckerLabelDirection.left,
    this.padding,
    this.value = false,
    this.onChanged,
    this.mainAxisSize = MainAxisSize.max,
    this.isDisable = false,
    this.activeView,
    this.disableView,
    this.unActiveView,
    this.optionList,
    this.onChange,
  })  : assert(optionList != null),
        assert(optionList is List<String>),
        assert((optionList ?? []).length > 0),
        super(key: key);

  ///主轴方向
  Axis direction;

  /// 图标方向
  CheckerLabelDirection? labelDirection;

  /// 边距
  EdgeInsetsGeometry? padding;

  /// 值
  bool value;

  /// 点击事件
  Function(bool?)? onChanged;

  /// 主轴应占用多少空间
  MainAxisSize? mainAxisSize;

  /// 是否禁用
  bool? isDisable;

  /// 启用icon
  Widget? activeView;

  /// 未启用icon
  Widget? unActiveView;

  /// 禁用icon
  Widget? disableView;

  ///列表
  List<String>? optionList;

  ///复选框选中状态改变回调
  Function(int?)? onChange;

  @override
  State<StatefulWidget> createState() {
    return DSRadioGroupState();
  }
}

///复选框组State
class DSRadioGroupState extends State<DSRadioGroup> {
  ///选中索引
  int _select = -1;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> list = [];
    for (var i = 0; i < (widget.optionList ?? []).length; i++) {
      final String item = (widget.optionList ?? [])[i];
      list.add(
        DSRadio(
          title: Text(item),
          labelDirection: widget.labelDirection,
          padding: widget.padding,
          value: i == _select,
          mainAxisSize: widget.mainAxisSize,
          isDisable: widget.isDisable,
          activeView: widget.activeView,
          unActiveView: widget.unActiveView,
          disableView: widget.disableView,
          onChanged: (checked) {
            _select = i;
            if (widget.onChange != null) {
              widget.onChange!(i);
            }
            setState(() {});
          },
        ),
      );
    }

    if (widget.direction == Axis.horizontal) {
      return Wrap(
        children: list,
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: list,
      );
    }
  }
}
