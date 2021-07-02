import 'dart:async';

import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/notice_bar/notice_bar_theme.dart';

/// 通知栏
class DSNoticeBar extends StatefulWidget {

  /// 展示文字
  List<String> text;

  // /// 展示组件
  // Widget? child;

  /// 滚动方向
  AxisDirection direction;

  /// 速度
  double speed;

  /// 是否滚动    方向是横向生效
  bool scrollable;

  /// 左图标
  IconData? leadingIcon;

  /// 左组件
  Widget? leading;

  /// 右图标
  IconData? actionIcon;

  /// 右组件
  Widget? action;

  /// 点击关闭回调
  Function? close;

  /// 点击通知栏触发
  Function? click;

  /// 构造
  DSNoticeBar({
    required this.text,
    this.direction = AxisDirection.left,
    // this.child,
    this.speed = 3,
    this.scrollable = true,
    this.leading,
    this.leadingIcon,
    this.action,
    this.actionIcon,
    this.close,
    this.click,
  });

  @override
  _DSNoticeBarState createState() => _DSNoticeBarState();
}

class _DSNoticeBarState extends State<DSNoticeBar>
    with TickerProviderStateMixin {
  AnimationController? _animationController;

  Timer? _timer;

  int index = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }

  void initController(){

    _animationController = AnimationController(vsync: this);

    reSetDuration();

    _animationController!.addStatusListener((status) {

      if(status == AnimationStatus.completed){

        if(index < widget.text.length - 1){
          index ++;
        }else{
          index = 0;
        }

        setState(() {

        });

        reSetDuration();

        Future.delayed(const Duration(microseconds: 1000), () {
          _animationController!.reset();
          _animationController!.forward();
        });

      }

    });

    Future.delayed(Duration(microseconds: 1000), () {
      _animationController!.forward();
    });

  }

  void reSetDuration(){

    final double second = widget.text[index].toString().length / widget.speed.toDouble();

    _animationController!.duration = Duration(milliseconds: (second * 1000).toInt());

  }

  @override
  void dispose() {
    if (_timer != null) {
      _timer!.cancel();
      _timer = null;
    }
    if (_animationController != null) {
      _animationController!.stop();
      _animationController!.dispose();
      _animationController = null;
    }
    super.dispose();
  }

  Widget getHorizontal() {
    return ClipRect(
      child: SlideTransition(
        position: Tween(begin: const Offset(-1.0,0.0),end: const Offset(1.0,0.0)).animate(_animationController!),
        child: DSText(
          data: widget.text[index],
          maxLines: 1,
          style: DSNoticeBarTheme.of(context).textStyle,
        ),
      ),
    );
  }

  Widget getNormalHorizontal() {
    return Row(
      children: [
        Expanded(
            child: DSText(
          data: widget.text[index],
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.black,fontSize: 14),
        ))
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    if (widget.scrollable && _animationController == null) {
      initController();
    }

    final noticeThemeData = DSNoticeBarTheme.of(context);

    return DSTouchable(
      onPress: () {
        if(widget.click != null){
          widget.click!();
        }
      },
      child: Container(
        padding: noticeThemeData.padding,
        child: Row(
          children: [
            if (widget.leading != null || widget.leadingIcon != null)
              widget.leading ??
                  Icon(
                    widget.leadingIcon,
                    color: noticeThemeData.leadingIconColor,
                    size: noticeThemeData.leadingIconSize,
                  ),
            Expanded(
              child : Container(
                padding: noticeThemeData.contentMargin,
                child: widget.scrollable ? getHorizontal() : getNormalHorizontal(),
              )
            ),
            if (widget.action != null || widget.actionIcon != null)
              widget.action ??
              DSTouchable(
                onPress: () {
                  if (widget.close != null) {
                    widget.close!();
                  }
                },
                child: Icon(
                  widget.actionIcon,
                  color: noticeThemeData.actionIconColor,
                  size: noticeThemeData.actionIconSize,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
