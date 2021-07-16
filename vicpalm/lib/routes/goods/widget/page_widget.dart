import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';

/// 页面组件
class PageWidget extends StatelessWidget {

  ///
  PageWidget({
    Key? key,
    required this.body,
    this.showAppBar,
    this.title,
    this.titleStyle,
    this.titleLabel,
    this.leading,
    this.action,
    this.brightness,
    this.backgroundColor,
    this.appBarColor,
    this.drawer,
    this.resizeToAvoidBottomInset,
    this.onWillPop,
    this.bottomNavigationBar,
  }) : super(key: key);

  BuildContext? mContext;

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

  @override
  Widget build(BuildContext context) {
    mContext = context;

    return WillPopScope(
      onWillPop: willPop,
      child: Scaffold(
          backgroundColor: backgroundColor ?? DSColors.color_F8,
          resizeToAvoidBottomInset: resizeToAvoidBottomInset ?? false,
          appBar: (showAppBar ?? true) ? AppBar(
              elevation: 0,
              automaticallyImplyLeading: false,
              backgroundColor: appBarColor ??
                  DSColors.primaryColor,
                  // Theme.of(context).appBarTheme.backgroundColor,
              brightness: brightness ??
                  ((Theme.of(context).brightness != Brightness.dark)
                      ? Brightness.light
                      : Brightness.dark),
              title: Container(
                child: Row(children: <Widget>[
                  InkWell(
                    onTap: () {
                      willPop();
                    },
                    child: Container(
                      width: 60,
                      height: 50,
                      child: leading ??
                          Row(
                            children: const [
                              Icon(Icons.keyboard_arrow_left,
                                  color: Colors.white, size: 35)
                            ],
                          ),
                    ),
                  ),
                  if (title == null) Expanded(
                          child: Text(titleLabel ?? "",
                              style: titleStyle ?? Theme.of(context)
                                  .appBarTheme
                                  .titleTextStyle
                                  ?.copyWith(fontSize: 18),
                              textAlign: TextAlign.center)) else Expanded(child: title!),
                  Row(
                    children: action ??
                        [
                          Container(
                            width: 60,
                          )
                        ],
                  ),
                ]),
              )) : null,
          body: GestureDetector(
            onTap: () {
              FocusScope.of(context).requestFocus(FocusNode());
            },
            child: SafeArea(
              child: body,
            ),
          ),
        bottomNavigationBar: bottomNavigationBar,
      ),
    );
  }

  Future<bool> willPop() async {
    if (onWillPop != null) {
      onWillPop!();
    } else {
      Navigator.pop(mContext!);
    }
    return false;
  }
}
