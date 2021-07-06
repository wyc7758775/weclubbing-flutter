import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/sidebar/sidebar_theme.dart';

///侧边导航
// ignore: must_be_immutable
class DSSidebar extends StatefulWidget {
  /// 切换导航项时触发
  Function(int)? change;

  /// 展示索引(初始坐标)
  int active;

  ///选中颜色
  Color? selectedColor;

  ///未选择颜色
  Color? unSelectColor;

  ///是否显示下边框
  bool? border;

  ///子集高
  double? menuHeight;

  ///子集宽
  double? menuWidth;

  /// 子项
  List<String>? items;

  /// 内容
  List<Widget>? content;

  ///
  DSSidebar({
    Key? key,
    required this.items,
    this.content,
    this.change,
    this.menuHeight,
    this.menuWidth,
    this.active = 0,
    this.selectedColor,
    this.unSelectColor,
    this.border = false,
  }) : super(key: key);

  @override
  _DSSidebarState createState() => _DSSidebarState();
}

class _DSSidebarState extends State<DSSidebar> {
  int _selectedIdx = 0;

  @override
  void initState() {
    if (widget.content != null) {
      assert(widget.content!.length == widget.items!.length);
    }
    _selectedIdx = widget.active;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final sidebarTheme = DSSidebarTheme.of(context);
    return Scaffold(
      backgroundColor: sidebarTheme.activeBackgroundColor,
      body: Row(
        children: <Widget>[
          Container(
            width: widget.menuWidth ?? sidebarTheme.listWidth,
            height: MediaQuery.of(context).size.height,
            color: sidebarTheme.backgroundColor,
            child: ListView.builder(
              itemCount: widget.items?.length,
              itemBuilder: (context, index) {
                return DSTouchable(
                  onPress: () {
                    setState(() {
                      _selectedIdx = index;
                      if (widget.change != null) {
                        widget.change!(index);
                      }
                    });
                  },
                  child: Column(
                    children: <Widget>[
                      Container(
                        height: widget.menuHeight ?? sidebarTheme.itemHeight,
                        color: (_selectedIdx == index)
                            ? sidebarTheme.activeBackgroundColor
                            : const Color.fromARGB(0, 0, 0, 0),
                        child: Row(
                          children: <Widget>[
                            Container(
                              width: sidebarTheme.indicatorWidth,
                              height: sidebarTheme.indicatorHeight,
                              color: (_selectedIdx == index)
                                  ? sidebarTheme.activeColor
                                  : null,
                            ),
                            Expanded(
                              child: Center(
                                child: DSText(
                                  data: widget.items![index],
                                  style: TextStyle(
                                    color: (_selectedIdx == index)
                                        ? sidebarTheme.activeColor
                                        : sidebarTheme.disableColor,
                                    fontSize: sidebarTheme.labelSize,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: widget.border! ? 1 : 0,
                        color: Colors.black,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: Center(
              child: widget.content?[_selectedIdx] ??
                  Text(
                    widget.items![_selectedIdx],
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
