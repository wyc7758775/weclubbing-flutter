
import 'package:flutter/material.dart';

/// 骨架屏
class DSSkeleton extends StatefulWidget {

  /// 子组件
  Widget? child;

  /// 构造
  DSSkeleton({
    Key? key,
    this.child,
  }) : super(key: key);

  @override
  _DSSkeletonState createState() => _DSSkeletonState();
}

class _DSSkeletonState extends State<DSSkeleton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: getChild(),
    );
  }

  Widget getChild(){

    Widget temp = widget.child!;

    change(widget.child!);

    return widget.child!;

  }

  Widget change(Widget res){

    List<Widget>? children;

    Widget? child;

    if(res is Column){

      Column column = res as Column;

      children = column.children;

    }else if(res is Row){

      Row row = res as Row;

      children = row.children;

    }else if(res is Container){

      Container container = res as Container;

      child = container.child;

    }else if(res is Expanded){
      Expanded expanded = res as Expanded;

      child = expanded.child;
    }

    if(child != null){

      res = change(child);

    }else if(children != null){

      for(int i=0;i<children.length;i++){
        children[i] = change(children[i]);
      }

    }

    if(res is Image){

      if((res.width ?? 0) > 0 || (res.height ?? 0) > 0){

        res = Container(
          width: res.width,
          height: res.height,
          color: Colors.grey,
        );
      }

    }else if(res is Text){

      Text text = res as Text;

      res = LayoutBuilder(builder: (BuildContext context, BoxConstraints constraints) {
        print(constraints.maxWidth);
        return Container(
//          width: constraints.maxWidth,
          height: text.style?.fontSize ?? 14,
          color: Colors.grey,
        );
      },);

    }

    return res;

  }

}

