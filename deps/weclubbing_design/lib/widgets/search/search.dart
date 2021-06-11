import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 搜索
class DSSearch extends StatefulWidget {
  /// 高
  double height;

  /// 宽
  double? width;

  /// 边距
  EdgeInsets? padding;

  /// 搜索框颜色
  Color? color;

  /// 背景颜色
  Color? backgroundColor;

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

  ///
  DSSearch({
    Key? key,
    this.height = 44,
    this.width,
    this.padding =
        const EdgeInsets.only(left: 12, right: 12, top: 6, bottom: 6),
    this.backgroundColor = const Color(0xffF8F8F8),
    this.color = Colors.white,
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
  }) : super(key: key);

  @override
  _DSSearchState createState() => _DSSearchState();
}

class _DSSearchState extends State<DSSearch> {
  TextEditingController controller = TextEditingController();

  List<Widget> list = [];

  @override
  Widget build(BuildContext context) {

    if(widget.value != controller.text){
      controller.text = widget.value;
    }

    return Container(
      width: widget.width,
      height: widget.height,
      padding: widget.padding,
      color: widget.color,
      child: Row(
        children: [
          if (widget.title != null)
            Container(
                margin: const EdgeInsets.only(right: 17),
                child: DSText(
                  data: widget.title,
                  style:
                      const TextStyle(fontSize: 15, color: Color(0xff27292B)),
                )),
          if (widget.ahead != null)
            Container(
                margin: const EdgeInsets.only(right: 16),
                child: Row(
                  children: widget.ahead!,
                )),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(
                  left: (widget.height -
                          4 -
                          (widget.padding?.top ?? 0) -
                          (widget.padding?.bottom ?? 0)) /
                      2,
                  right: (widget.height -
                          4 -
                          (widget.padding?.top ?? 0) -
                          (widget.padding?.bottom ?? 0)) /
                      2),
              height: widget.height -
                  (widget.padding?.top ?? 0) -
                  (widget.padding?.bottom ?? 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular((widget.height -
                        (widget.padding?.top ?? 0) -
                        (widget.padding?.bottom ?? 0)) /
                    2)),
                color: widget.backgroundColor,
              ),
              child: widget.textAlign == TextAlign.center ? getCenterView() : getOtherView()
            ),
          ),
          if (widget.actions != null)
            Container(
              margin: const EdgeInsets.only(left: 17),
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
    return LayoutBuilder(builder: (BuildContext context, BoxConstraints constraints) {

      final double maxWidth = constraints.maxWidth - (widget.showIcon ? 32:0) - (widget.showClear ? 32:0);

      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (widget.showIcon)
            Container(
              margin: const EdgeInsets.only(right: 8),
              child: const Icon(
                Icons.search,
                color: Color(0xff858C96),
              ),
            ),
          Container(
            constraints: BoxConstraints(
              maxWidth: maxWidth
            ),
            child: IntrinsicWidth(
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
                margin: const EdgeInsets.only(left: 8),
                child: const Icon(
                  Icons.cancel,
                  color: Colors.black,
                ),
              ),
            )
        ],
      );
    },);
  }

  Widget getOtherView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.showIcon)
          Container(
            margin: const EdgeInsets.only(right: 8),
            child: const Icon(
              Icons.search,
              color: Color(0xff858C96),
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
              margin: const EdgeInsets.only(left: 8),
              child: const Icon(
                Icons.cancel,
                color: Colors.black,
              ),
            ),
          ),
        if(widget.rightIcon != null)
          widget.rightIcon!
      ],
    );
  }
}
