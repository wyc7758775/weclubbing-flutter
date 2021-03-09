import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';

class LayoutItem extends StatefulWidget{
  /// 初始化
  const LayoutItem({
    Key? key,
    required this.span,
    this.offset,
    this.styles,
    required this.child,
  }) : super(key: key);

  /// 列宽
  final double? span;

  /// 列元素偏移距离
  final double? offset;

  /// 样式
  final DSViewStyles? styles;

  final Widget child;

  @override
  State<StatefulWidget> createState() => _LayoutItemState();

}

class _LayoutItemState extends State<LayoutItem>{

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return DSView(

      styles: widget.styles,
      children: [widget.child],

    );
//    return Container(
//      child: widget.child,
//    );

  }

}