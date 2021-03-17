import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/view/view_styles_types.dart';

import '../design_widgets.dart';
import 'checkbox.dart';
import 'checkbox_group_styles.dart';

///复选框组方向
enum DSCheckboxGroupDirection {
  ///横向
  horizontal,

  ///纵向
  vertical,
}

///复选框组
class DSCheckboxGroup extends StatefulWidget {
  ///复选框组
  DSCheckboxGroup({
    Key? key,
    this.styles,
    this.checkList,
    this.max = 0,
    this.direction = DSCheckboxGroupDirection.vertical,
    this.disabled = true,
    this.onChange,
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
  List<bool?>? checkList;

  ///子组件
  List<DSCheckbox>? children;

  ///复选框方向
  DSCheckboxGroupDirection direction;

  ///复选框选中状态改变回调
  Function(List<bool>?)? onChange;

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
      for (DSCheckbox checkbox in widget.children ?? []) {
        widget.checkList?.add(checkbox.check);
      }
    }

    DSCheckboxGroupDirection direction = widget.direction;
    DSViewStylesFlexWrap wrap = DSViewStylesFlexWrap.nowrap;
    if (direction == DSCheckboxGroupDirection.horizontal) {
      wrap = DSViewStylesFlexWrap.wrap;
    }
    if (direction == DSCheckboxGroupDirection.horizontal &&
        (widget.colNum ?? 0) > 1) {
      direction = DSCheckboxGroupDirection.vertical;
      wrap = DSViewStylesFlexWrap.nowrap;
    }
    List<Widget> list = [];
    List<Widget> rowList = [];
    for (var i = 0; i < (widget.children ?? []).length; i++) {
      DSCheckbox item = (widget.children ?? [])[i];

      item.check = (widget.checkList ?? [])[i];

      list.add(DSView(
        styles: DSViewStyles(marginRight: 10),
        children: [
          DSCheckbox(
            styles: item.styles,
            text: item.text,
            labelDisabled: item.labelDisabled,
            normalIcon: item.normalIcon,
            check: item.check,
            checkedIcon: item.checkedIcon,
            onChange: (check) {
              if (check ?? false) {
                if ((widget.max ?? 0) > 0) {
                  int count = 0;
                  (widget.checkList ?? []).map((check) {
                    if (check ?? false) {
                      count++;
                    }
                  }).toList();

                  if (count >= (widget.max ?? 0)) {
                    item.check = false;
                    setState(() {});
                  } else {
                    (widget.checkList ?? [])[i] = check;
                  }
                } else {
                  (widget.checkList ?? [])[i] = check;
                }
              } else {
                (widget.checkList ?? [])[i] = check;
              }
            },
          )
        ],
      ));

      if (widget.colNum != 1 && i == ((widget.colNum ?? 0) - 1)) {
        rowList.add(DSView(
          styles: widget._styles.getOptionStyles(),
          children: list,
        ));
        list = [];
      }
    }

    if (list.length > 0 && widget.colNum != 1) {
      rowList.add(DSView(
        styles: widget._styles.getOptionStyles(),
        children: list,
      ));
    }

    return DSView(
      styles: widget._styles
          .getContainerStyles(widget.direction, widget.colNum ?? 0),
      children: widget.colNum == 1 ? list : rowList,
    );

//    return DSView(
//      styles: _styles,
//      children: (widget.children ?? []).asMap().keys.map((index) {
//        DSCheckbox item = (widget.children ?? [])[index];
//        item.check = (widget.checkList??[])[index];
//        item.iconSize = widget.iconSize ?? 20;
//        item.checkColor = widget.checkedColor ?? Colors.black;
////        if (((widget.checkList ?? []).length - 1) > index) {
////          item.check = (widget.checkList ?? [])[index];
////        }
//        item.onChange = (check) {
//          if (check ?? false) {
//            if ((widget.max ?? 0) > 0) {
//              int count = 0;
//              (widget.checkList ?? []).map((check) {
//                if (check ?? false) {
//                  count++;
//                }
//              }).toList();
//
//              if (count >= (widget.max ?? 0)) {
//                item.check = false;
//                setState(() {});
//              } else {
//                (widget.checkList ?? [])[index] = check;
//              }
//            } else {
//              (widget.checkList ?? [])[index] = check;
//            }
//          } else {
//            (widget.checkList ?? [])[index] = check;
//          }
//        };
//        return DSView(
//          styles: DSViewStyles(marginRight: 10),
//          children: [
//            DSCheckbox(
//              styles: item.styles,
//              text: item.text,
//              iconSize: item.iconSize,
//              lableSize: item.lableSize,
//              lableColor: item.lableColor,
//              labelDisabled: item.labelDisabled,
//              normalIcon: item.normalIcon,
//              normalColor: item.normalColor,
//              check: item.check,
//              checkIcon: item.checkIcon,
//              checkColor: item.checkColor,
//              onChange: item.onChange,
//            )
//          ],
//        );
//      }).toList(),
//    );
  }

  ///全选
  void selectAll() {
    for (var i = 0; i < (widget.checkList ?? []).length; i++) {
      widget.checkList?[i] = true;
      widget.children?[i].check = true;
    }
    setState(() {});
  }

  ///反选
  void selectInvert() {
    for (var i = 0; i < (widget.checkList ?? []).length; i++) {
      widget.checkList?[i] = !(widget.checkList?[i] ?? false);
      widget.children?[i].check = widget.checkList?[i];
    }
    setState(() {});
  }
}
