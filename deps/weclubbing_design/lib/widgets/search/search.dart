import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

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

  /// 文本框是否可用
  bool enable;

  /// 键盘按钮
  TextInputAction textInputAction;

  /// 点击action回调
  Function(String value)? onSubmitted;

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
    this.enable = true,
    this.textInputAction = TextInputAction.search,
    this.onSubmitted,
  }) : super(key: key);

  @override
  _DSSearchState createState() => _DSSearchState();
}

class _DSSearchState extends State<DSSearch> {
  TextEditingController controller = TextEditingController();

  List<Widget> list = [];

  @override
  Widget build(BuildContext context) {
    final seachThemeData = DSSearchTheme.of(context);

    final EdgeInsets padding = EdgeInsets.only(
        left: seachThemeData.padding!,
        right: seachThemeData.padding!,
        top: 6,
        bottom: 6);
    final double height = seachThemeData.height!;

    if (widget.value != controller.text) {
      controller.text = widget.value;
    }

    return Container(
      height: seachThemeData.height,
      padding: padding,
      color: seachThemeData.color,
      child: Row(
        children: [
          if (widget.title != null)
            Container(
                margin: EdgeInsets.only(right: seachThemeData.aheadPadding!),
                child: Text(
                  widget.title!,
                  style: TextStyle(
                      fontSize: seachThemeData.labelSize,
                      color: seachThemeData.labelColor),
                )),
          if (widget.ahead != null)
            Container(
                margin: EdgeInsets.only(right: seachThemeData.aheadPadding!),
                child: Row(
                  children: widget.ahead!,
                )),
          Expanded(
            child: Container(
                padding: EdgeInsets.only(
                    left: (height - 4 - padding.top - padding.bottom) / 2,
                    right: (height - 4 - padding.top - padding.bottom) / 2),
                height: height - padding.top - padding.bottom,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(
                      height - padding.top - padding.bottom / 2)),
                  color: seachThemeData.backgroundColor,
                ),
                child: widget.textAlign == TextAlign.center
                    ? getCenterView(seachThemeData)
                    : getOtherView(seachThemeData)),
          ),
          if (widget.actions != null)
            Container(
              margin: EdgeInsets.only(left: seachThemeData.actionPadding!),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: widget.actions!,
              ),
            )
        ],
      ),
    );
  }

  Widget getCenterView(DSSearchThemeData seachThemeData) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double maxWidth = constraints.maxWidth -
            (widget.showIcon
                ? (seachThemeData.iconSize! + seachThemeData.iconPadding!)
                : 0) -
            (widget.showClear
                ? (seachThemeData.clearPadding! + seachThemeData.clearSize!)
                : 0);

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.showIcon)
              Container(
                margin: EdgeInsets.only(right: seachThemeData.iconPadding!),
                child: Icon(
                  Icons.search,
                  color: seachThemeData.iconColor,
                  size: seachThemeData.iconSize,
                ),
              ),
            Container(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: IntrinsicWidth(
                child: TextField(
                  textInputAction: widget.textInputAction,
                  onSubmitted:widget.onSubmitted,
                  enabled: widget.enable,
                  controller: controller,
                  decoration: InputDecoration(
                    border:
                        const OutlineInputBorder(borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.all(0),
                    hintText: widget.placeholder,
                    hintStyle: TextStyle(
                      color: seachThemeData.hintColor,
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
                  if (widget.onChange != null) {
                    widget.onChange!(controller.text);
                  }
                  setState(() {});
                },
                child: Container(
                  margin: EdgeInsets.only(left: seachThemeData.clearPadding!),
                  child: Icon(
                    Icons.cancel,
                    color: seachThemeData.clearColor,
                    size: seachThemeData.clearSize,
                  ),
                ),
              )
          ],
        );
      },
    );
  }

  Widget getOtherView(DSSearchThemeData seachThemeData) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.showIcon)
          Container(
            margin: EdgeInsets.only(right: seachThemeData.iconPadding!),
            child: Icon(
              Icons.search,
              color: seachThemeData.iconColor,
              size: seachThemeData.iconSize,
            ),
          ),
        Expanded(
          child: TextField(
            textInputAction: widget.textInputAction,
            onSubmitted:widget.onSubmitted,
            enabled: widget.enable,
            controller: controller,
            decoration: InputDecoration(
              border: const OutlineInputBorder(borderSide: BorderSide.none),
              contentPadding: const EdgeInsets.all(0),
              hintText: widget.placeholder,
              hintStyle: TextStyle(
                color: seachThemeData.hintColor,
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
              if (widget.onChange != null) {
                widget.onChange!(controller.text);
              }
              setState(() {});
            },
            child: Container(
              margin: EdgeInsets.only(left: seachThemeData.clearPadding!),
              child: Icon(
                Icons.cancel,
                color: seachThemeData.clearColor,
                size: seachThemeData.clearSize,
              ),
            ),
          ),
        if (widget.rightIcon != null) widget.rightIcon!
      ],
    );
  }
}
