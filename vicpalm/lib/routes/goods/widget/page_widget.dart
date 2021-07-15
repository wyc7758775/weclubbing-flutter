import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 页面组件
class PageWidget extends StatelessWidget {
  ///
  PageWidget({
    Key? key,
    required this.body,
    this.appBar,
    this.showAppBar,
    this.title,
    this.titleStyle,
    this.titleLabel,
    this.leading,
    this.leadingColor,
    this.action,
    this.brightness,
    this.backgroundColor,
    this.appBarColor,
    this.drawer,
    this.resizeToAvoidBottomInset,
    this.onWillPop,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonAnimator,
    this.floatingActionButtonLocation,
  }) : super(key: key);

  /// 上下文
  BuildContext? mContext;

  /// 自定义Appbar
  AppBar? appBar;

  /// 是否显示标题栏
  bool? showAppBar;

  /// 页面组件
  Widget body;

  /// 标题
  String? titleLabel;

  /// 标题组件
  Widget? title;

  /// 标题样式
  TextStyle? titleStyle;

  /// 左按钮
  Widget? leading;

  /// 左图标颜色
  Color? leadingColor;

  /// 右侧操作按钮
  List<Widget>? action;

  /// 状态栏文字颜色 light,dark;
  Brightness? brightness;

  /// 页面背景颜色
  Color? backgroundColor;

  /// 标题栏颜色
  Color? appBarColor;

  /// 侧滑
  Drawer? drawer;

  /// 软键盘弹出时是否从新计算页面大小
  bool? resizeToAvoidBottomInset;

  /// 返回触发
  Function? onWillPop;

  /// 导航栏
  Widget? bottomNavigationBar;

  /// 浮动按钮
  Widget? floatingActionButton;

  /// 浮动按钮位置
  FloatingActionButtonLocation? floatingActionButtonLocation;

  /// 按钮动画
  FloatingActionButtonAnimator? floatingActionButtonAnimator;

  @override
  Widget build(BuildContext context) {
    mContext = context;

    return WillPopScope(
      onWillPop: willPop,
      child: Scaffold(
        backgroundColor: backgroundColor ?? DSColors.color_F8,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset ?? false,
        appBar: appBar ??
            ((showAppBar ?? true)
                ? AppBar(
                    elevation: 0,
                    automaticallyImplyLeading: false,
                    backgroundColor: appBarColor ?? DSColors.primaryColor,
                    // Theme.of(context).appBarTheme.backgroundColor,
                    brightness: brightness ??
                        ((Theme.of(context).brightness != Brightness.dark)
                            ? Brightness.light
                            : Brightness.dark),
                    title: Row(children: <Widget>[
                      DSTouchable(
                        onPress: () {
                          willPop();
                        },
                        child: SizedBox(
                          width: 60,
                          height: 50,
                          child: leading ??
                              Row(
                                children: [
                                  Icon(Icons.keyboard_arrow_left,
                                      color: leadingColor ?? Colors.white,
                                      size: 35)
                                ],
                              ),
                        ),
                      ),
                      if (title == null)
                        Expanded(
                            child: Text(titleLabel ?? "",
                                style: titleStyle ??
                                    Theme.of(context)
                                        .appBarTheme
                                        .titleTextStyle
                                        ?.copyWith(fontSize: 18),
                                textAlign: TextAlign.center))
                      else
                        Expanded(child: title!),
                      Row(
                        children: action ??
                            [
                              Container(
                                width: 60,
                              )
                            ],
                      ),
                    ]))
                : null),
        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).requestFocus(FocusNode());
          },
          child: body,
        ),
        bottomNavigationBar: bottomNavigationBar,
        floatingActionButton: floatingActionButton,
        floatingActionButtonAnimator: floatingActionButtonAnimator,
        floatingActionButtonLocation: floatingActionButtonLocation,
      ),
    );
  }

  /// 返回事件
  Future<bool> willPop() async {
    if (onWillPop != null) {
      onWillPop!();
    } else {
      Navigator.pop(mContext!);
    }
    return false;
  }
}
