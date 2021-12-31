import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/12/30 15:45
/// 说明: 遮罩
class MaskPage extends StatelessWidget {
  /// 遮罩
  const MaskPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withAlpha(80),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: context.color_primary,
              borderRadius: BorderRadius.circular(100),
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

/// create by 韦斌 on 2021/12/30 15:47
/// 说明: 锁遮罩
class LockPage extends StatelessWidget {
  /// 锁遮罩
  const LockPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.color_000000.withOpacity(0.4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.lock_outlined,
            color: context.color_ffffff,
          ),
        ],
      ),
    );
  }
}

/// create by 韦斌 on 2021/12/30 15:47
/// 说明: 提示文字
class HintPage extends StatelessWidget {
  /// 提示文字
  const HintPage({
    this.hint,
    Key? key,
  }) : super(key: key);

  /// 提示文字
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wbSize.s12,
        vertical: context.wbSize.s4,
      ),
      decoration: BoxDecoration(
        color: context.color_000000.withOpacity(0.3),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(
            context.wbSize.radius8,
          ),
          bottomRight: Radius.circular(
            context.wbSize.radius8,
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.dashboard_outlined,
            size: context.wbSize.iconSize12,
            color: context.color_ffffff,
          ),
          SizedBox(
            width: context.wbSize.s6,
          ),
          Text(
            hint ?? "基础智控版",
            style: context.t11.color_ffffff(context),
          ),
        ],
      ),
    );
  }
}
