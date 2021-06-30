import 'package:flutter/material.dart';

/// 方向
enum CheckerLabelDirection {
  /// 左边
  left,

  /// 右边
  right,
}

class DSCheckbox extends StatefulWidget {
  ///
  DSCheckbox({
    Key? key,
    this.title,
    this.labelDirection = CheckerLabelDirection.left,
    this.padding,
    this.value = false,
    this.onChanged,
    this.mainAxisSize = MainAxisSize.max,
    this.isDisable = false,
    this.activeView,
    this.disableView,
    this.unActiveView,
  }) : super(key: key);

  /// 标题
  Widget? title;

  /// 图标方向
  CheckerLabelDirection? labelDirection;

  /// 边距
  EdgeInsetsGeometry? padding;

  /// 值
  bool value;

  /// 点击事件
  Function(bool?)? onChanged;

  /// 主轴应占用多少空间
  MainAxisSize? mainAxisSize;

  /// 是否禁用
  bool? isDisable;

  /// 启用icon
  Widget? activeView;

  /// 未启用icon
  Widget? unActiveView;

  /// 禁用icon
  Widget? disableView;

  @override
  _DSCheckboxState createState() => _DSCheckboxState();
}

class _DSCheckboxState extends State<DSCheckbox> {
  ///
  Widget point() {
    if (widget.isDisable!) {
      return widget.disableView ??
          const Icon(
            Icons.check_circle_sharp,
            color: Color(0xFFDADEE2),
          );
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: Container(
        key: UniqueKey(),
        child: widget.value
            ? widget.activeView ??
                const Icon(
                  Icons.check_circle_sharp,
                  color: Color(0xFF2E6DFF),
                )
            : widget.unActiveView ??
                const Icon(
                  Icons.radio_button_unchecked,
                  color: Colors.grey,
                ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (!widget.isDisable!) {
          widget.value = !widget.value;
          widget.onChanged != null ? widget.onChanged!(widget.value) : null;

          setState(() {});
        }
      },
      child: Padding(
        padding: widget.padding ??
            const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 12,
            ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          textDirection: widget.labelDirection == CheckerLabelDirection.left
              ? TextDirection.ltr
              : TextDirection.rtl,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            point(),
            if (widget.mainAxisSize == MainAxisSize.min)
              Flexible(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: widget.labelDirection == CheckerLabelDirection.left
                        ? 8
                        : 0,
                    right: widget.labelDirection == CheckerLabelDirection.right
                        ? 8
                        : 0,
                  ),
                  child: widget.title,
                ),
              )
            else
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: widget.labelDirection == CheckerLabelDirection.left
                        ? 8
                        : 0,
                    right: widget.labelDirection == CheckerLabelDirection.right
                        ? 8
                        : 0,
                  ),
                  child: widget.title,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
