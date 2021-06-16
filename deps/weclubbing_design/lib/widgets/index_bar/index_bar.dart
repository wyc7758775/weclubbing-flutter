import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

/// 简单的模型
class DSIndexBarSimpleModel{

  String title;

  List<String>? child;

  ///
  DSIndexBarSimpleModel({
    required this.title,
    this.child,
  });

}

class DSIndexBar extends StatefulWidget {

  /// 主体结构
  IndexedWidgetBuilder? headBuilder;

  /// 子结构
  Widget Function(BuildContext context,int section,int index)? childBuilder;

  /// 右侧索引组件
  Widget Function(BuildContext context,int index,bool isCheck)? tagBuilder;

  /// 总行数
  int? count;

  /// 子行数数组
  List<int>? childCount;

  /// 头行高
  double? headHeight;

  /// 子行高
  double? childHeight;

  ///
  DSIndexBar({
    required this.count,
    required this.childCount,
    required this.headBuilder,
    required this.childBuilder,
    required this.tagBuilder,
    required this.headHeight,
    required this.childHeight,
  });

  DSIndexBar.simple({
    required List<DSIndexBarSimpleModel> data,
    DSIndexBarStyle? style,
  }){

    style ??= DSIndexBarStyle();

    headHeight ??= style.headHeight;
    childHeight ??= style.childHeight;

    count = data.length;
    childCount = data.map((item){
      return item.child?.length ?? 0;
    }).toList();

    headBuilder = (BuildContext context,int index){
      return Container(
        height: headHeight,
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: style!.dividerColor!)),
          color: style!.headColor,
        ),
        padding: style.padding,
        child: Row(
          children: [DSText(data: data[index].title,style: style.headTextStyles,)],
        ),
      );
    };

    childBuilder = (BuildContext context,int section,int index){
      if(data[section].child != null){
        return Container(
          height: childHeight,
          decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: style!.dividerColor!)),
              color: style!.childColor
          ),
          padding: style.padding,
          child: Row(
            children: [DSText(data: data[section].child![index],style: style.childTextStyles,)],
          ),
        );
      }else{
        return Container();
      }
    };

    tagBuilder = (BuildContext context,int index,bool isCheck){
      return Container(
        padding: const EdgeInsets.all(5),
        margin: const EdgeInsets.only(bottom: 2),
        decoration: BoxDecoration(
          // borderRadius: const BorderRadius.all(Radius.circular(10)),
          color: Colors.black.withOpacity(0.5),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: DSText(data: data[index].title,style: TextStyle(color: isCheck ? Colors.red : Colors.white),),
        ),
      );
    };

  }

  @override
  _DSIndexBarState createState() => _DSIndexBarState();
}

class _DSIndexBarState extends State<DSIndexBar> {
  final ScrollController _controller = ScrollController();

  int showIndex = 0;

  double headTop = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _controller.addListener(() {
      double pos = _controller.offset;

      for (int i = 0; i < widget.count!; i++) {

        double min = getPositionByIndex(i);
        double max = getPositionByIndex(i+1);

        if(pos > min && pos <= max){
          showIndex = i;
        }

      }

      pos = _controller.offset;
      final double min = getPositionByIndex(showIndex+1) - widget.headHeight!;
      final double max = getPositionByIndex(showIndex+1);
      if (pos < 0) {
        headTop = -pos;
      } else if (pos > min && pos < max) {
        headTop = min - pos;
        if (headTop < -widget.headHeight!) {
          headTop = 0;
        }
      } else {
        headTop = 0;
      }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Container(
        child: Stack(
          children: [
            ListView.builder(
              controller: _controller,
              itemCount: widget.count!,
              itemBuilder: (BuildContext context, int index) {
                return Column(
                  children: [
                    widget.headBuilder!(context,index),
                    Column(
                      children: List.filled(widget.childCount![index], null, growable: false).asMap().keys.map((i) {
                        return widget.childBuilder!(context,index,i);
                      }).toList(),
                    )
                  ],
                );
              },
            ),
            Positioned(
                top: headTop,
                left: 0,
                right: 0,
                child: widget.headBuilder!(context,showIndex)
            ),
            Positioned(
              right: 10,
              top: 0,
              bottom: 0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.filled(widget.count!, null, growable: false).asMap().keys.map((i) {
                      return InkWell(
                        onTap: () {
                          final double pixels = getPositionByIndex(i) + 1;
                          _controller.animateTo(pixels,
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.linear);
                        },
                        child: widget.tagBuilder!(context,i,i == showIndex),
                      );
                    }).toList(),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  double getPositionByIndex(int index) {
    double pixels = 0;
    for (int m = 0; m < widget.count!; m++) {
      if (m >= index) {
        break;
      }
      pixels += widget.headHeight!;
      pixels += widget.childCount![m] * widget.childHeight!;
    }
    return pixels;
  }
}
