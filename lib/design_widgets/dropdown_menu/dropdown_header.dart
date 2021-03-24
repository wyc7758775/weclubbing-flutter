import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/get_x/get_x.dart' as getx;
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_controller.dart';
import 'package:weclubbing/design_widgets/icon/icon_data.dart';

import 'dropdown_header_styles.dart';
import 'dropdown_menu_styles.dart';

///对齐方式
enum DSDropdownMenuAlign {
  spaceAround,
  spaceBetween,
  expanded,
  end,
  start,
  center
}

///下拉菜单
class DSDropdownHeader extends StatefulWidget {
  ///下拉菜单
  DSDropdownHeader({
    Key? key,
    @required this.items,
    @required this.controller,
    @required this.stackKey,
    this.styles,
    this.align = DSDropdownMenuAlign.center,
    this.onItemTap,
  }) : super(key: key);

  final DSDropdownHeaderStyles? styles;
  final DSDropdownMenuController? controller;
  final Function(int)? onItemTap;
  final List<DSDropDownItem>? items;
  final GlobalKey? stackKey;
  final DSDropdownMenuAlign align;

  DSDropdownHeaderStyles get _styles => styles ?? DSDropdownHeaderStyles();

  @override
  State<StatefulWidget> createState() {
    return _DSDropdownHeaderState();
  }
}

class _DSDropdownHeaderState extends State<DSDropdownHeader>
    with SingleTickerProviderStateMixin {
  bool _isShowDropDownItemWidget = false;
  double? _screenWidth;
  int? _menuCount;
  GlobalKey _keyDropDownHeader = GlobalKey();
  TextStyle? _dropDownStyle;
  Color? _iconDropDownColor;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.controller!.addListener(_onController);
  }

  void _onController() {
    if (mounted) {
      setState(() {});
    }
//    print(widget.controller.menuIndex);
  }

  @override
  Widget build(BuildContext context) {

    MediaQueryData mediaQuery = MediaQuery.of(context);
    _screenWidth = mediaQuery.size.width;
    _menuCount = (widget.items!).length;

    var gridView = Expanded(child: GridView.count(
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: _menuCount ?? 0,
      childAspectRatio: (_screenWidth! / _menuCount!) /
          widget._styles.getContainerStyles().height!,
      children: widget.items!.map<Widget>((item) {
        return _menu(item);
      }).toList(),
    ));

    return DSView(
      key: _keyDropDownHeader,
      styles: widget._styles.getContainerStyles(),
      children: [gridView],
    );

    return Container(
      key: _keyDropDownHeader,
      height: 50,
//      padding: EdgeInsets.only(top: 1, bottom: 1),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1),
      ),
      child: gridView,
    );
  }

  dispose() {
    super.dispose();
  }

  Widget _menu(DSDropDownItem item) {
    int index = widget.items!.indexOf(item);
    int menuIndex = widget.controller!.menuIndex;
    _isShowDropDownItemWidget = index == menuIndex && widget.controller!.isShow;

    return GestureDetector(
      onTap: () {
        final RenderBox overlay =
            widget.stackKey!.currentContext!.findRenderObject() as RenderBox;

        final RenderBox dropDownItemRenderBox =
            _keyDropDownHeader.currentContext!.findRenderObject() as RenderBox;

        var position =
            dropDownItemRenderBox.localToGlobal(Offset.zero, ancestor: overlay);
//        print("POSITION : $position ");
        var size = dropDownItemRenderBox.size;
//        print("SIZE : $size");

        widget.controller!.dropDownHeaderHeight = size.height + position.dy;

        if (index == menuIndex) {
          if (widget.controller!.isShow) {
            widget.controller!.hide();
          } else {
            widget.controller!.show(index);
          }
        } else {
          if (widget.controller!.isShow) {
            widget.controller!.hide(isShowHideAnimation: false);
          }
          widget.controller!.show(index);
        }

        if (widget.onItemTap != null) {
          widget.onItemTap!(index);
        }

        setState(() {});
      },
      child: DSView(
        styles: widget._styles.getItemStyles(widget.align),
        children: [
          DSTextView(
            text: item.title,
            styles: widget._styles.getLabelStyles(_isShowDropDownItemWidget),
          ),
          DSIcon(
            _isShowDropDownItemWidget
                ? item.iconData ?? DSIcons.arrowDown
                : item.iconData ?? DSIcons.arrowUp,
            color: _isShowDropDownItemWidget ? widget._styles.activeTheme.iconSelectedColor : widget._styles.activeTheme.iconColor,
            size: item.iconSize ?? widget._styles.activeTheme.iconSize,
          )
        ],
//        child: Row(
//          mainAxisAlignment: MainAxisAlignment.center,
//          children: <Widget>[
//            Expanded(
//              child: Row(
//                mainAxisAlignment: MainAxisAlignment.center,
//                children: <Widget>[
//                  Flexible(
//                    child: Text(
//                      item.title,
//                      maxLines: 1,
//                      overflow: TextOverflow.ellipsis,
//                      style: _isShowDropDownItemWidget
//                          ? _dropDownStyle
//                          : widget.style.merge(item.style),
//                    ),
//                  ),
//                  Icon(
//                    !_isShowDropDownItemWidget
//                        ? item.iconData ?? Icons.arrow_drop_down
//                        : item.iconData ?? Icons.arrow_drop_up,
//                    color: _isShowDropDownItemWidget
//                        ? _iconDropDownColor
//                        : item?.style?.color ?? widget.iconColor,
//                    size: item.iconSize ?? widget.iconSize,
//                  ),
//                ],
//              ),
//            ),
//            index == widget.items!.length - 1
//                ? Container()
//                : Container(
//                    height: widget.dividerHeight,
//                    decoration: BoxDecoration(
//                      border: Border(
//                        right: BorderSide(color: widget.dividerColor, width: 1),
//                      ),
//                    ),
//                  )
//          ],
//        ),
      ),
    );
  }
}

class DSDropDownItem {
  final String title;
  final IconData? iconData;
  final double? iconSize;
  final TextStyle? style;

  DSDropDownItem(this.title, {this.iconData, this.iconSize, this.style});
}
