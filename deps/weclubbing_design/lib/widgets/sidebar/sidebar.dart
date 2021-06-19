import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///侧边导航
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
    this.menuHeight = 50.0,
    this.menuWidth = 100.0,
    this.active = 0,
    this.selectedColor = Colors.blue,
    this.unSelectColor = const Color.fromARGB(255, 248, 248, 248),
    this.border = false,
  }) : super(key: key);

  @override
  _DSSidebarState createState() => _DSSidebarState();
}

class _DSSidebarState extends State<DSSidebar> {
  int _selectedIdx = 0;
  double _menuHeight = 0;
  double _menuWidth = 0;

  @override
  void initState() {
    if (widget.content != null) {
      assert(widget.content!.length == widget.items!.length);
    }
    _selectedIdx = widget.active;
    _menuHeight = widget.menuHeight!;
    _menuWidth = widget.menuWidth!;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: <Widget>[
          Container(
            width: _menuWidth,
            height: MediaQuery.of(context).size.height,
            color: widget.unSelectColor,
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
                        height: _menuHeight,
                        color: (_selectedIdx == index)
                            ? Colors.white
                            : const Color.fromARGB(0, 0, 0, 0),
                        child: Row(
                          children: <Widget>[
                            Container(
                              width: 3,
                              height: _menuHeight * 2 / 3,
                              color: (_selectedIdx == index)
                                  ? widget.selectedColor
                                  : null,
                            ),
                            Expanded(
                              child: Center(
                                child: Text(
                                  widget.items![index],
                                  style: TextStyle(
                                    color: (_selectedIdx == index)
                                        ? widget.selectedColor
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        height: widget.border! ? 1 : 0,
                        color: Colors.black,
                      )
                    ],
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: Container(
              child: Center(
                child: widget.content?[_selectedIdx] ??
                    Text(
                      widget.items![_selectedIdx],
                    ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
