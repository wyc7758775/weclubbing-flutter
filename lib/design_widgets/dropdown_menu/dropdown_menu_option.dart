
import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/icon/icon_data.dart';

import '../design_widgets.dart';

///菜单选项
class DSDropdownMenuOption extends StatefulWidget {

  ///构造
  DSDropdownMenuOption({
    Key? key,
    this.title,
    this.iconData,
    this.checked = false,
    this.clickBack
  }):super(key:  key);

  ///标题
  String? title;

  ///选中图标
  DSIconData? iconData;

  ///是否选中
  bool? checked;

  /// 点击回调
  Function? clickBack;

  @override
  _DSDropdownMenuOptionState createState() => _DSDropdownMenuOptionState();
}

class _DSDropdownMenuOptionState extends State<DSDropdownMenuOption> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        if(widget.clickBack != null){
          widget.clickBack!();
        }
      },
      child: DSView(
        styles: DSViewStyles(
          paddingLeft: 15,
          paddingRight: 15,
          height: 45,
          borderBottomWidth: 1,
          borderBottomColor: Colors.grey,
          alignItems: DSViewStylesAlignItems.center,
          display: DSViewStylesDisplay.flex,
          backgroundColor: Colors.white
        ),
        children: [
          DSView(
            styles: DSViewStyles(
              flex: 1,
              marginRight: 10
            ),
            children: [
              DSTextView(
                text: widget.title,
                styles: DSTextViewStyles(),
              )
            ],
          ),
          if(widget.checked ?? false)
            DSIcon(widget.iconData ?? DSIcons.success,size: 20,color: Colors.red,)
        ],
      ),
    );
  }
}
