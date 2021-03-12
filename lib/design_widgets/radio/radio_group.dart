import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/view/view_styles_types.dart';

import '../design_widgets.dart';
import 'radio.dart';

///复选框组方向
enum DSRadioGroupDirection {
  ///横向
  horizontal,

  ///纵向
  vertical,
}
///复选框组
class DSRadioGroup extends StatefulWidget {

  ///复选框组
  DSRadioGroup({
    Key? key,
    this.checkedColor,
    this.checkedIcon,
    this.iconSize = 20,
    this.normalIcon,
    this.normalColor,
    this.direction = DSRadioGroupDirection.vertical,
    this.disabled = true,
    this.labelDisabled = true,
    this.optionList,
    this.onChange,
    this.colNum = 1,
    this.justify = DSViewStylesJustifyContent.flexStart,
    this.shape = DSRadioShape.circle,
    this.labelColor,
    this.labelSize,
    this.radioDirection = DSRadioDirection.left,
    this.spacing = 10,
    this.optionSpacing = 10,
  })  : assert(optionList != null),
        assert(optionList is List<String>),
        assert((optionList??[]).length > 0),
        super(key: key);

  ///选中颜色
  Color? checkedColor;

  ///选中图标
  DSIcon? checkedIcon;

  ///Icon大小
  double? iconSize;

  ///未选中图标
  DSIcon? normalIcon;

  ///未选中颜色
  Color? normalColor;

  ///单选框方向
  DSRadioGroupDirection direction;

  ///是否可用
  bool? disabled;

  /// 文字是否可点击
  final bool? labelDisabled;

  ///选项文字
  List<String>? optionList;

  ///复选框选中状态改变回调
  Function(bool ?)? onChange;

  ///每行显示数量
  int? colNum;

  ///主轴对齐方式
  DSViewStylesJustifyContent? justify;

  ///文字颜色
  Color? labelColor;

  ///文字大小
  double? labelSize;

  ///图标形状 ，圆形，方形
  DSRadioShape? shape;

  ///文字方向
  DSRadioDirection? radioDirection;

  ///图标与文字间距
  double? spacing;

  ///选项间距离
  double optionSpacing;

  @override
  State<StatefulWidget> createState() {
    return DSRadioGroupState();
  }
}

///复选框组State
class DSRadioGroupState extends State<DSRadioGroup> {
  DSViewStyles? _styles;

  ///选中索引
  int _select = -1;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    DSRadioGroupDirection direction = widget.direction;
    DSViewStylesFlexWrap wrap = DSViewStylesFlexWrap.nowrap;
    if(direction == DSRadioGroupDirection.horizontal){
      wrap = DSViewStylesFlexWrap.wrap;
    }
    if(direction == DSRadioGroupDirection.horizontal && (widget.colNum??0) > 1){
      direction = DSRadioGroupDirection.vertical;
      wrap = DSViewStylesFlexWrap.nowrap;
    }
    _styles = DSViewStyles(
      flexDirection: direction == DSRadioGroupDirection.horizontal ? DSViewStylesFlexDirection.row : DSViewStylesFlexDirection.column ,
      flexWrap: wrap,
    );
    List<Widget> list = [];
    List<Widget> rowList = [];
    for(var i=0;i<(widget.optionList ??[]).length;i++){

      String item = (widget.optionList ?? [])[i];
      double marginRight = widget.optionSpacing;
      double marginBottom = widget.optionSpacing;
//      if(widget.direction == DSRadioGroupDirection.vertical){
//        marginBottom = widget.optionSpacing;
//      }else{
//        marginRight = widget.optionSpacing;
//      }
      list.add(DSView(
        styles: DSViewStyles(marginRight: marginRight,marginBottom: marginBottom),
        children: [
          DSRadio(
            text: item,
            disabled: widget.disabled,
            labelDisabled: widget.labelDisabled,
            checked: i == _select,
            checkedColor: widget.checkedColor,
            checkedIcon: widget.checkedIcon,
            normalIcon: widget.normalIcon,
            normalColor: widget.normalColor,
            labelColor: widget.labelColor,
            iconSize: widget.iconSize,
            shape: widget.shape,
            radioDirection: widget.radioDirection,
            spacing: widget.spacing,
            onChange: (checked){
              _select = i;
              setState(() {

              });
            },
          )
        ],
      ));

      if(widget.colNum != 1 && i == ((widget.colNum??0)-1)){
        rowList.add(DSView(
          styles: DSViewStyles(
              display: DSViewStylesDisplay.flex,
              flexDirection: DSViewStylesFlexDirection.row,
              justifyContent: widget.justify
          ),
          children: list,
        ));
        list = [];
      }

    }

    if(list.length > 0 && widget.colNum != 1){
      rowList.add(DSView(
        styles: DSViewStyles(
            display: DSViewStylesDisplay.flex,
            flexDirection: DSViewStylesFlexDirection.row,
            justifyContent: widget.justify
        ),
        children: list,
      ));
    }

    return DSView(
      styles: _styles,
      children: widget.colNum == 1 ? list : rowList,
    );
  }
}
