import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 弹出窗
class Alert {
  ///
  static void show(
      {Widget? view,
      String? title,
      String? leftText,
      String? rightText,
      Function? leftAction,
      Function? rightAction,
      bool? actionHidden}) {
    showDialog<dynamic>(
        context: Get.context!,
        builder: (BuildContext context) {
          return AlertDialogs(
            view: view,
            title: title,
            leftText: leftText,
            leftAction: leftAction,
            rightText: rightText,
            rightAction: rightAction,
            actionHidden: actionHidden,
          );
        });
  }
}

///
class AlertDialogs extends Dialog {
  /// 展示组件
  final Widget? view;

  /// 左右点击事件
  final Function? leftAction, rightAction;

  /// 左右标题，对话框标题
  final String? leftText, rightText;

  /// 标题
  final String? title;

  /// 是否隐藏操作按钮
  final bool? actionHidden;

  ///
  const AlertDialogs({
    Key? key,
    this.view,
    this.title,
    this.leftText,
    this.rightText,
    this.leftAction,
    this.rightAction,
    this.actionHidden,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      child: Material(
        type: MaterialType.transparency, //透明类型
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: GestureDetector(
            child: Center(
                child: SizedBox(
              width: size.width - 120,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    child: Column(
                      children: <Widget>[
                        (title ?? "").isEmpty
                            ? Container()
                            : Container(
                                height: 40,
                                color: Colors.white,
                                padding:
                                    const EdgeInsets.only(left: 20, right: 20),
                                child: Row(
                                  children: <Widget>[
                                    Expanded(
                                      child: Text(
                                        title ?? "",
                                        style:
                                            context.t16.color_000000(context),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                        if (view != null)
                          Container(
                            constraints: const BoxConstraints(minHeight: 90),
                            color: Colors.white,
                            padding: EdgeInsets.only(
                                left: (actionHidden ?? false) ? 0 : 20,
                                right: (actionHidden ?? false) ? 0 : 20),
                            child: Row(
                              children: <Widget>[
                                Expanded(
                                  child: view!,
                                )
                              ],
                            ),
                          ),
                        (actionHidden ?? false)
                            ? Container()
                            : Container(
                                height: 50,
                                padding:
                                    const EdgeInsets.only(left: 20, right: 20),
                                decoration:
                                    BoxDecoration(color: context.color_white),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: <Widget>[
                                    Expanded(
                                      child: InkWell(
                                        child: Container(
                                          height: 35,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: context.color_primary,
                                                width: 1),
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(17.5)),
                                          ),
                                          child: Center(
                                            child: Text(
                                              leftText ?? "取消",
                                              style: TextStyle(
                                                  color: context.color_primary),
                                            ),
                                          ),
                                        ),
                                        onTap: () {
                                          if (leftAction != null) {
                                            leftAction!();
                                          } else {
                                            Navigator.pop(context);
                                          }
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 20, height: 50),
                                    Expanded(
                                      child: InkWell(
                                        child: Container(
                                          height: 35,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(17.5)),
                                              color: context.color_primary),
                                          child: Center(
                                              child: Text(rightText ?? "确认",
                                                  style: TextStyle(
                                                      color: context
                                                          .color_white))),
                                        ),
                                        onTap: () {
                                          if (rightAction != null) {
                                            rightAction!();
                                          } else {
                                            Navigator.pop(context);
                                          }
                                        },
                                      ),
                                    )
                                  ],
                                ),
                              )
                      ],
                    ),
                  ),
                ],
              ),
            )),
            onTap: () {},
          ),
        ),
      ),
      onTap: () {
        Navigator.pop(context);
      },
    );
  }
}
