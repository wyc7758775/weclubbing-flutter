
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/collapse/collapse_theme.dart';

/// 折叠面板
class DSCollapse extends StatefulWidget {
  /// 子组件
  // List<DSCollapseItem>? items;

  /// 头
  Widget Function(BuildContext context, int index, bool isCheck)? headBuilder;

  /// 子
  Widget Function(BuildContext context, int index, bool isCheck)? childBuilder;

  /// 展开列表  长度与总数一致，否则按顺序,默认折叠
  List<bool>? statueList;

  /// 是否可以点击 长度与总数一致，否则按顺序,默认可以
  List<bool>? disableList;

  /// 头总数
  int? count;

  /// 子数组
  List<int>? childCount;

  /// 是否开启手风琴模式(同时只有一项展开)
  bool accordion;

  /// 右图标组件
  Widget? iconWidget;

  /// 右图标
  IconData? icon;

  /// 构造
  DSCollapse({
    // this.items,
    this.accordion = false,
    this.headBuilder,
    this.childBuilder,
    this.statueList,
    this.childCount,
    this.count,
    this.disableList,
    this.iconWidget,
    this.icon,
  }) {
    if ((statueList?.length ?? 0) < count!) {
      statueList ??= [];
      for (int i = statueList?.length ?? 0; i < count!; i++) {
        statueList!.add(false);
      }
    }
    if ((disableList?.length ?? 0) < count!) {
      disableList ??= [];
      for (int i = disableList?.length ?? 0; i < count!; i++) {
        disableList!.add(true);
      }
    }
  }

  @override
  _DSCollapseState createState() => _DSCollapseState();
}

class _DSCollapseState extends State<DSCollapse> with TickerProviderStateMixin {

  AnimationController? _animationController;

  int index = -1;

  List<List<double>> animateList = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));

    for (int i = 0; i < widget.count!; i++) {
      animateList.add([0.0, 0.0]);
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _animationController!.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      child: Column(
        children: animateList.isNotEmpty ? getItems() : [],
      ),
    );
  }

  List<Widget> getItems() {

    DSCollapseThemeData collapseThemeData = DSCollapseTheme.of(context);

    final List<Widget> items = [];
    for (int i = 0; i < widget.count!; i++) {
      items.add(ClipRect(
        child: Column(
          children: [
            InkWell(
              onTap: () {
                if (widget.disableList![i]) {
                  itemClick(i);
                }
              },
              child: Container(
                padding: collapseThemeData.padding,
                color: collapseThemeData.headColor,
                child: Row(children: [
                  Expanded(
                      child:
                          widget.headBuilder!(context, i, widget.statueList![i])),
                  Container(
                    margin: EdgeInsets.only(left: 20),
                    child: Row(
                      children: [
                        RotationTransition(
                          turns: Tween(
                            begin: index == i
                                ? (widget.statueList![i] ? 0.5 : 0.0)
                                : (widget.statueList![i] ? 0.0 : 0.5),
                            end: index == i
                                ? (widget.statueList![i] ? 0.0 : 0.5)
                                : (widget.statueList![i] ? 0.0 : 0.5),
                          ).animate(_animationController!),
                          child: widget.iconWidget ?? Icon(
                            widget.icon ?? Icons.keyboard_arrow_down,
                            color: collapseThemeData.iconColor,
                            size: collapseThemeData.iconSize,
                          ),
                        )
                      ],
                    ),
                  )
                ]),
              ),
            ),
            getChild(i)
          ],
        ),
      ));
    }

    return items;
  }

  void itemClick(int i) {
    index = i;
    if (widget.accordion) {
      for (int i = 0; i < widget.statueList!.length; i++) {
        if (i != index) {
          if (widget.statueList![i]) {
            widget.statueList![i] = false;
          }
        }
      }

      widget.statueList![i] = true;

    }else{
      widget.statueList![i] = !widget.statueList![i];
    }
    setState(() {});
    _animationController!.reset();
    _animationController!.forward();

    print(widget.statueList);
  }

  Widget getChild(int i) {
    return ClipRect(
      child: SlideTransition(
        position: Tween(
          begin: Offset(
              0,
              index == i
                  ? (widget.statueList![i] ? -1 : 0)
                  : (widget.statueList![i] ? 0 : -1)),
          end: Offset(
              0,
              index == i
                  ? (widget.statueList![i] ? 0 : -1)
                  : (widget.statueList![i] ? 0 : -1)),
        ).animate(_animationController!),
        child: SizeTransition(
            sizeFactor: Tween(
              begin: index == i ? (widget.statueList![i] ? 0.0 : 1.0) : (widget.statueList![i] ? 1.0 : 0.0),
              end: index == i ? (widget.statueList![i] ? 1.0 : 0.0) : (widget.statueList![i] ? 1.0 : 0.0),
            ).animate(_animationController!),
            child: widget.childBuilder!(context, i, widget.statueList![i])),
      ),
    );
  }
}
