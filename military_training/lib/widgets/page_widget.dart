import 'package:flutter/material.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 页面组件
// ignore: must_be_immutable
class PageWidget extends StatelessWidget {
  ///
  PageWidget({
    Key? key,
    required this.body,
    this.appBar,
    this.elevation = 0,
    this.showLeading = true,
    this.showAppBar = true,
    this.title,
    this.leadingWidth,
    this.titleSpacing,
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
    this.isTouchHideInput,
    this.onWillPop,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonAnimator,
    this.floatingActionButtonLocation,
  }) : super(key: key);

  /// 上下文
  BuildContext? mContext;

  /// 标题栏下阴影线粗细
  final double elevation;

  /// 是否显示leading
  final bool showLeading;

  /// leading宽
  final double? leadingWidth;

  /// 标题和leading间距
  final double? titleSpacing;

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
  List<Widget>? action = [];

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

  /// 是否触碰隐藏软键盘
  bool? isTouchHideInput;

  /// 浮动按钮位置
  FloatingActionButtonLocation? floatingActionButtonLocation;

  /// 按钮动画
  FloatingActionButtonAnimator? floatingActionButtonAnimator;

  // @override
  // StatelessElement createElement() {
  //   action!.add(Container(width: 12));
  //   return super.createElement();
  // }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: (onWillPop == null) ? null : willPop,
      child: Scaffold(
        backgroundColor: backgroundColor ?? DSColors.f8,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        appBar: appBar ?? getAppBar(context),
        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).requestFocus(FocusNode());
          },
          onVerticalDragUpdate: (isTouchHideInput ?? true)
              ? (details) {
                  FocusScope.of(context).requestFocus(FocusNode());
                }
              : null,
          child: body,
        ),
        bottomNavigationBar: bottomNavigationBar,
        floatingActionButton: floatingActionButton,
        floatingActionButtonAnimator: floatingActionButtonAnimator,
        floatingActionButtonLocation: floatingActionButtonLocation,
      ),
    );
  }

  ///
  AppBar? getAppBar(BuildContext context) {
    if (!(showAppBar ?? true)) {
      return null;
    }

    List<Widget> temp = [];
    temp.addAll(action ?? []);
    temp.add(Container(width: 12));

    return AppBar(
      elevation: elevation,
      automaticallyImplyLeading: showLeading,
      backgroundColor: appBarColor ?? DSColors.white,
      brightness: brightness ??
          ((Theme.of(context).brightness != Brightness.dark)
              ? Brightness.light
              : Brightness.dark),
      centerTitle: true,
      titleSpacing: titleSpacing,
      title: title ??
          Text(
            titleLabel ?? "",
            style: TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 17,
                    color: DSColors.title)
                .merge(titleStyle),
          ),
      leadingWidth: leadingWidth,
      leading: showLeading
          ? leading ??
              DSTouchable(
                onPress: willPop,
                child: Icon(
                  Icons.arrow_back_ios,
                  color: leadingColor ?? DSColors.title,
                ),
              )
          : null,
      iconTheme: IconThemeData(color: leadingColor),
      actions: temp,
    );
  }

  /// 返回事件
  Future<bool> willPop() async {
    if (onWillPop != null) {
      onWillPop!();
    } else {
      Navigator.pop(mContext!);
    }
    return true;
  }
}
