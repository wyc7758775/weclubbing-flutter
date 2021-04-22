import 'dart:async';

import 'package:flutter/material.dart';

/// 轮播
class DSSwipe<T> extends StatefulWidget {

  /// imageList
  List<T>? imageList;

  /// 子组件
  List<Widget>? children;

  /// 指示器位置
  AxisDirection? indicatorPosition;

  ///

  /// 构造
  DSSwipe({
    Key? key,
    this.imageList,
    this.children,
    this.indicatorPosition = AxisDirection.down,
  })  : assert(imageList is List<Image> || imageList is List<String>),
        assert(imageList != null || children != null),
        super(key: key);

  @override
  _DSSwipeState createState() => _DSSwipeState();
}

class _DSSwipeState extends State<DSSwipe> {
  List<Widget> pageList = [];

  PageController? _pageController;

  int _index = 0;

  int total = 0;

  Timer? _timer;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _pageController = PageController(initialPage: 1);

    _pageController!.addListener(() {
      //PageView滑动的距离
      double offset = _pageController!.offset;
      //当前显示的页面的索引
      double page = _pageController!.page!;
      _index = _pageController!.page!.toInt();

      if (page == _index) {
        if (!_timer!.isActive) {
          initTimer();
        }
      }

      if (page == 0) {
        _pageController!.jumpToPage(total - 2);
      } else if (page == total - 1) {
        _pageController!.jumpToPage(1);
      }
    });

    initTimer();
  }

  void initTimer() {
    _timer =
        Timer.periodic(const Duration(milliseconds: 3000), (time) => change());
  }

  void change() {
    if (_index < total) {
      _index++;
    } else {
      _index = 0;
    }

    _pageController!.animateToPage(
      _index,
      curve: Curves.ease,
      duration: Duration(milliseconds: 1000),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    if (_pageController != null) {
      _pageController!.dispose();
    }
    if (_timer != null) {
      _timer!.cancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanDown: (details) {
        _timer?.cancel();
      },
      child: Container(
        child: Stack(
          alignment: getStackAlign(),
          children: [
            Container(
              child: PageView.builder(
                itemCount: total =
                    (widget.children ?? widget.imageList!).length + 2,
                physics: BouncingScrollPhysics(),
                controller: _pageController,
                scrollDirection: (widget.indicatorPosition == AxisDirection.up ||
                    widget.indicatorPosition == AxisDirection.down) ? Axis.horizontal : Axis.vertical,
                onPageChanged: (int index) {
                  _index = index;
                  setState(() {

                  });
                },
                itemBuilder: (BuildContext context, int index) {
                  return initPage(context, index);
                },
              ),
            ),
            Positioned(
                bottom:
                    widget.indicatorPosition == AxisDirection.down ? 20 : null,
                top: widget.indicatorPosition == AxisDirection.up ? 20 : null,
                left:
                    widget.indicatorPosition == AxisDirection.left ? 20 : null,
                right:
                    widget.indicatorPosition == AxisDirection.right ? 20 : null,
                child: getIndicator())
          ],
        ),
      ),
    );
  }

  AlignmentDirectional getStackAlign() {
    if (widget.indicatorPosition == AxisDirection.up) {
      return AlignmentDirectional.topCenter;
    } else if (widget.indicatorPosition == AxisDirection.down) {
      return AlignmentDirectional.bottomCenter;
    } else if (widget.indicatorPosition == AxisDirection.left) {
      return AlignmentDirectional.centerStart;
    } else {
      return AlignmentDirectional.centerEnd;
    }
  }

  Widget getIndicator() {
    return Wrap(
      direction: (widget.indicatorPosition == AxisDirection.up ||
              widget.indicatorPosition == AxisDirection.down)
          ? Axis.horizontal
          : Axis.vertical,
      spacing: 10,
      children: widget.imageList!.asMap().keys.map((i){
        return Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
                color: (_index - 1 == i || (i == 0 && _index == 0) || ((i == widget.imageList!.length - 1) && (_index == widget.imageList!.length + 1))) ? Colors.blue : Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(5))),
          );
      }).toList(),
    );
  }

  Widget initPage(BuildContext context, int index) {
    String? temp;
    if (index == 0) {
      temp = widget.imageList![widget.imageList!.length - 1] as String;
    } else if (index == total - 1) {
      temp = widget.imageList![0] as String;
    } else {
      temp = widget.imageList![index - 1] as String;
    }
    return Image.network(temp);
  }
}
