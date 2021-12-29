import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/12/16 17:12
/// 说明: 第一种按钮类型
class BtnItemFirst extends StatelessWidget {
  /// 第一种按钮类型
  const BtnItemFirst({
    this.child,
    this.titleLabel,
    this.size,
    this.onTap,
    Key? key,
  }) : super(key: key);

  /// 视图
  final Widget? child;

  /// 标题
  final String? titleLabel;

  /// 大小
  final Size? size;

  /// 点击事件
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      child: child ?? Text(titleLabel ?? '提交申请'),
      style: ButtonStyle(
        minimumSize:
            MaterialStateProperty.all(size ?? const Size.fromHeight(40)),
        backgroundColor: MaterialStateProperty.all(context.color_primary),
        elevation: MaterialStateProperty.all(0),
        shape: MaterialStateProperty.all(
          const StadiumBorder(),
        ),
      ),
      onPressed: () {
        FocusScope.of(context).requestFocus(FocusNode());
        if (onTap != null) {
          onTap!();
        }
      },
    );
  }
}
