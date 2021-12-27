import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import '../../theme/theme.dart';
import '../touchable/touchable.dart';

part 'notice_bar_theme.dart';

/// 通知栏
class DSNoticeBar extends StatefulWidget {
  /// 构造
  const DSNoticeBar({
    Key? key,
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
  }) : super(key: key);

  /// 展示文字
  final List<String> text;

  /// 展示组件
  // final Widget? child;

  /// 滚动方向
  final AxisDirection direction;

  /// 速度
  final double speed;

  /// 是否滚动    方向是横向生效
  final bool scrollable;

  /// 左图标
  final IconData? leadingIcon;

  /// 左组件
  final Widget? leading;

  /// 右图标
  final IconData? actionIcon;

  /// 右组件
  final Widget? action;

  /// 点击关闭回调
  final Function? close;

  /// 点击通知栏触发
  final Function? click;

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

  void initController() {
    _animationController = AnimationController(vsync: this);

    reSetDuration();

    _animationController!.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (index < widget.text.length - 1) {
          index++;
        } else {
          index = 0;
        }

        setState(() {});

        reSetDuration();

        Future.delayed(const Duration(microseconds: 1000), () {
          _animationController!.reset();
          _animationController!.forward();
        });
      }
    });

    Future.delayed(const Duration(microseconds: 1000), () {
      _animationController!.forward();
    });
  }

  void reSetDuration() {
    final double second =
        widget.text[index].toString().length / widget.speed.toDouble();

    _animationController!.duration =
        Duration(milliseconds: (second * 1000).toInt());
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
        position:
            Tween(begin: const Offset(-1.0, 0.0), end: const Offset(1.0, 0.0))
                .animate(_animationController!),
        child: Text(
          widget.text[index],
          maxLines: 1,
          style: DSNoticeBarTheme.of(context).textStyle!.adaptTextStyle,
        ),
      ),
    );
  }

  Widget getNormalHorizontal() {
    return Row(
      children: [
        Expanded(
            child: Text(
          widget.text[index],
          overflow: TextOverflow.ellipsis,
          style: DSNoticeBarTheme.of(context).textStyle!.adaptTextStyle,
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
        if (widget.click != null) {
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
                child: Container(
              padding: noticeThemeData.contentMargin,
              child:
                  widget.scrollable ? getHorizontal() : getNormalHorizontal(),
            )),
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
