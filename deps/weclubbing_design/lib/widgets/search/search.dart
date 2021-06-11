import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search_styles.dart';

/// 搜索
class DSSearch extends StatefulWidget {
  /// 提示文字
  String? placeholder;

  /// 文字是否居中
  TextAlign textAlign;

  /// 响应组件
  List<Widget>? actions;

  /// 标题
  String? title;

  /// 左边组件
  List<Widget>? ahead;

  /// 是否显示放大镜
  bool showIcon;

  /// 是否显示清楚按钮
  bool showClear;

  /// 文本内右组件   文本居中是不生效
  Widget? rightIcon;

  /// 文本值
  String value;

  /// 值回调
  Function(String)? onChange;

  /// 样式
  DSSearchStyles? styles;

  DSSearchStyles get _styles => styles ?? DSSearchStyles();

  ///
  DSSearch({
    Key? key,
    this.placeholder,
    this.textAlign = TextAlign.start,
    this.actions,
    this.title,
    this.ahead,
    this.showIcon = false,
    this.showClear = false,
    this.rightIcon,
    this.value = "",
    this.onChange,
    this.styles,
  }) : super(key: key);

  @override
  _DSSearchState createState() => _DSSearchState();
}

class _DSSearchState extends State<DSSearch> {
  TextEditingController controller = TextEditingController();

  List<Widget> list = [];

  @override
  Widget build(BuildContext context) {
    final EdgeInsets padding = widget._styles.padding!;
    final double height = widget._styles.height!;

    if (widget.value != controller.text) {
      controller.text = widget.value;
    }

    return Container(
      width: widget._styles.width,
      height: widget._styles.height,
      padding: padding,
      color: widget._styles.color,
      child: Row(
        children: [
          if (widget.title != null)
            Container(
                margin: EdgeInsets.only(right: widget._styles.aheadPadding!),
                child: DSText(
                  data: widget.title,
                  style: TextStyle(
                      fontSize: widget._styles.labelSize,
                      color: widget._styles.labelColor),
                )),
          if (widget.ahead != null)
            Container(
                margin: EdgeInsets.only(right: widget._styles.aheadPadding!),
                child: Row(
                  children: widget.ahead!,
                )),
          Expanded(
            child: Container(
                padding: EdgeInsets.only(
                    left: (height - 4 - padding.top - padding.bottom )/ 2,
                    right: (height - 4 - padding.top - padding.bottom) / 2),
                height: height - padding.top - padding.bottom,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(
                      height - padding.top - padding.bottom / 2)),
                  color: widget._styles.backgroundColor,
                ),
                child: widget.textAlign == TextAlign.center
                    ? getCenterView()
                    : getOtherView()),
          ),
          if (widget.actions != null)
            Container(
              margin: EdgeInsets.only(left: widget._styles.actionPadding!),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: widget.actions!,
              ),
            )
        ],
      ),
    );
  }

  Widget getCenterView() {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double maxWidth = constraints.maxWidth -
            (widget.showIcon
                ? (widget._styles.iconSize! + widget._styles.iconPadding!)
                : 0) -
            (widget.showClear
                ? (widget._styles.clearPadding! + widget._styles.clearSize!)
                : 0);

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.showIcon)
              Container(
                margin: EdgeInsets.only(right: widget._styles.iconPadding!),
                child: Icon(
                  Icons.search,
                  color: widget._styles.iconColor,
                  size: widget._styles.iconSize,
                ),
              ),
            Container(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: IntrinsicWidth(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    border:
                        const OutlineInputBorder(borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.all(0),
                    hintText: widget.placeholder,
                    hintStyle: const TextStyle(
                      color: Color(0xffABB1B8),
                      fontSize: 12,
                    ),
                  ),
                  textAlign: widget.textAlign,
                  onChanged: widget.onChange,
                ),
              ),
            ),
            if (widget.showClear)
              InkWell(
                onTap: () {
                  controller.clear();
                  setState(() {});
                },
                child: Container(
                  margin: EdgeInsets.only(left: widget._styles.clearPadding!),
                  child: Icon(
                    Icons.cancel,
                    color: widget._styles.clearColor,
                    size: widget._styles.clearSize,
                  ),
                ),
              )
          ],
        );
      },
    );
  }

  Widget getOtherView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.showIcon)
          Container(
            margin: EdgeInsets.only(right: widget._styles.iconPadding!),
            child: Icon(
              Icons.search,
              color: widget._styles.iconColor,
              size: widget._styles.iconSize,
            ),
          ),
        Expanded(
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              border: const OutlineInputBorder(borderSide: BorderSide.none),
              contentPadding: const EdgeInsets.all(0),
              hintText: widget.placeholder,
              hintStyle: const TextStyle(
                color: Color(0xffABB1B8),
                fontSize: 12,
              ),
            ),
            onChanged: widget.onChange,
          ),
        ),
        if (widget.showClear)
          InkWell(
            onTap: () {
              controller.clear();
              setState(() {});
            },
            child: Container(
              margin: EdgeInsets.only(left: widget._styles.clearPadding!),
              child: Icon(
                Icons.cancel,
                color: widget._styles.clearColor,
                size: widget._styles.clearSize,
              ),
            ),
          ),
        if (widget.rightIcon != null) widget.rightIcon!
      ],
    );
  }
}
