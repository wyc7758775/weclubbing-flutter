import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/cupertino.dart';

///
class InputContainer extends StatelessWidget {

  /// 构造
  const InputContainer(
      {Key? key,
        this.child,
        })
      : super(key: key);

  /// 子节点
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.only(left: 8, top: 12, right: 8),
        decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: child
    );
  }
}
