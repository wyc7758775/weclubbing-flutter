import 'package:flutter/material.dart';
import 'package:military_training/commons/styles/colors.dart';

/// App主要按钮
class MainButton extends StatelessWidget {
  ///
  const MainButton(
      {Key? key,
      this.width = double.infinity,
      this.height = 44,
      this.title,
      this.titleColor,
      this.titleSize = 15,
      this.child,
      this.onTap})
      : super(key: key);

  /// 宽
  final double width;

  /// 高
  final double height;

  /// 标题
  final String? title;

  /// 标题颜色
  final Color? titleColor;

  /// 标题文字大小
  final double titleSize;

  /// 子组件
  final Widget? child;

  /// 点击
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: DSColors.primaryColor,
          borderRadius: BorderRadius.circular(height / 2),
        ),
        child: child ??
            Center(
              child: Text(
                title ?? "",
                style: TextStyle(
                    color: titleColor ?? DSColors.white, fontSize: titleSize),
              ),
            ),
      ),
    );
  }
}
