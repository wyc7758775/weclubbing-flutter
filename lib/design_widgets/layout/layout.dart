import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/layout/layout_item.dart';

class Layout extends StatefulWidget{
  /// 初始化
  const Layout({
    Key? key,
    this.styles,
    this.gutter = 0,
    required this.children,
  }) : super(key: key);

  /// 样式
  final ViewStyles? styles;

  final double gutter;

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

      double width = constraints.maxWidth - (widget.gutter * (widget.children.length - 1));
      double cell = width/cellCount;

      List<Widget> list = [];
      for(var i = 0;i < widget.children.length;i++){
        var item = widget.children[i];
        if(item.span != null){

          item.styles?.copyWith(width: (item.span??0) * cell,marginRight: (i == widget.children.length - 1) ? 0 : widget.gutter,marginLeft: (item.offset??0) * cell);

//          list.add(View(
//            styles: ViewStyles(
//              width: (item.span??0) * cell,
//              height: 40,
//              backgroundColor: Colors.red[i*200],
//              marginRight: (i == widget.children.length - 1) ? 0 : widget.gutter,
//              marginLeft: (item.offset??0) * cell,
//            ),
//            children: [
//              item
//            ],
//          ));

//          list.add(item);
          list.add(Container(
            width: (item.span??0) * cell,
            margin: EdgeInsets.only(left: (item.offset??0) * cell,right: (i == widget.children.length - 1) ? 0 : widget.gutter),
            child: item,
          ));
        }else {
          return item;
        }
      }

      Widget res = View(
        styles: ViewStyles(
          flexDirection: ViewStylesFlexDirection.row,
          justifyContent: widget.styles?.justifyContent,
        ),
        children: list,
      );

      return View(
        styles: widget.styles,
        children:[res],
      );

    });

  }
  
}