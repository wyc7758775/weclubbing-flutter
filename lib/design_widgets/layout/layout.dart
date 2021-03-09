import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/layout/layout_item.dart';

class Layout extends StatefulWidget{
  /// 初始化
  const Layout({
    Key? key,
    this.span,
    this.offset,
    this.styles,
    required this.children,
  }) : super(key: key);

  /// 列宽
  final double? span;

  /// 列元素偏移距离
  final double? offset;

  /// 样式
  final DSViewStyles? styles;

  /// 子元素
  final List<LayoutItem> children;

  @override
  State<StatefulWidget> createState() => _LayoutState();

}

class _LayoutState extends State<Layout>{

  double? cellWidth;

  final int cellCount = 24;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return LayoutBuilder(builder: (context,constraints){

      var direction = widget.styles?.direction ?? DSViewStylesFlexDirection.column;

      double cell = constraints.maxWidth/cellCount;

      List<Widget> list = widget.children.map((item){
        if(item.span != null){
          return Container(
            width: (item.span??0) * cell,
            margin: EdgeInsets.only(left: (item.offset??0) * cell),
            child: item,
          );
        }else {
          return item;
        }
      }).toList();

      Widget res = Row(
        mainAxisAlignment: widget.styles?.nativeMainAxisAlignment ?? MainAxisAlignment.start,
        textDirection:direction == DSViewStylesFlexDirection.rowReverse ? TextDirection.rtl : TextDirection.ltr,
        children: list,
      );

      return DSView(
        styles: widget.styles,
        children:[res],
      );

    });

  }
  
}