import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/get_x/get_x.dart' as getx;
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_controller.dart';
import 'package:weclubbing/design_widgets/icon/icon_data.dart';

import 'dropdown_header_styles.dart';
import 'dropdown_menu_popup_styles.dart';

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
    required this.items,
    required this.controller,
    required this.stackKey,
    this.styles,
    this.align = DSDropdownMenuAlign.center,
    this.onItemTap,
  }) : super(key: key);

  final DSDropdownHeaderStyles? styles;
  final DSDropdownMenuController? controller;
  final Function(int)? onItemTap;
  final List<DSDropDownHeaderItem>? items;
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
  }

  @override
  Widget build(BuildContext context) {

    MediaQueryData mediaQuery = MediaQuery.of(context);
    _screenWidth = mediaQuery.size.width;
    _menuCount = (widget.items!).length;

    var temp = (_screenWidth! / _menuCount!) /
        widget._styles.getContainerStyles().height!;

    final gridView = Expanded(child: GridView.count(
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: _menuCount??0,
      childAspectRatio: temp,
      padding: EdgeInsets.all(0),
      children: widget.items!.map<Widget>((item) {
        return _menu(item);
      }).toList(),
    ),);

    return DSView(
      key: _keyDropDownHeader,
      styles: widget._styles.getContainerStyles(),
      children: [gridView]
    );

  }

  dispose() {
    super.dispose();
  }

  Widget _menu(DSDropDownHeaderItem item) {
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
        var size = dropDownItemRenderBox.size;

        widget.controller!.dropDownHeaderHeight = size.height + position.dy;
        widget.controller!.positionY = position.dy;
        widget.controller!.headerHeight = overlay.localToGlobal(Offset.zero).dy;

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
        styles: DSViewStyles(
          alignItems: DSViewStylesAlignItems.center,
        ),
        children: [
          DSView(
            styles: widget._styles.getItemStyles(widget.align),
            children: [
              DSTextView(
                text: item.title,
                styles: widget._styles.getLabelStyles(_isShowDropDownItemWidget),
              ),
              DSIcon(
                _isShowDropDownItemWidget
                    ? item.iconData ?? DSIcons.arrowUp
                    : item.iconData ?? DSIcons.arrowDown,
                color: _isShowDropDownItemWidget ? widget._styles.activeTheme.iconSelectedColor : widget._styles.activeTheme.iconColor,
                size: item.iconSize ?? widget._styles.activeTheme.iconSize,
                styles: DSViewStyles(
                    marginLeft: widget._styles.activeTheme.spacing
                ),
              )
            ],
          ),
          if(index != widget.items!.length - 1)
            DSView(
              styles: DSViewStyles(
                  width: 1,
                  height: 20,
                  backgroundColor: Colors.grey
              ),
            )
        ],
      ),
    );
  }
}

///菜单展示项
class DSDropDownHeaderItem {
  final String title;
  final IconData? iconData;
  final double? iconSize;
  final TextStyle? style;

  DSDropDownHeaderItem(this.title, {this.iconData, this.iconSize, this.style});
}
