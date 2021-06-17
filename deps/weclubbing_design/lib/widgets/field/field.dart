import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 输入框
class DSFieldBase extends StatefulWidget {
  ///
  DSFieldBase({
    Key? key,
    this.title,
    this.value,
    this.hint,
    this.maxLine,
    this.keyName,
    this.maxLength,
  }) : super(key: key);

  /// 标题
  String? title;

  /// 值
  String? value;

  /// 提示文字
  String? hint;

  /// 最大行数
  int? maxLine;

  /// 字段名称
  String? keyName;

  /// 最大输入
  int? maxLength;

  @override
  _DSFieldBaseState createState() => _DSFieldBaseState();
}

class _DSFieldBaseState extends State<DSFieldBase> {
  GlobalKey titleKey = GlobalKey();
  GlobalKey fieldKey = GlobalKey();

  double titleHeight = 14;

  String title = "";
  
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    
    if (title != widget.title) {
      title = widget.title ?? "";
      Future.delayed(Duration(microseconds: 50), () {
        titleHeight = (titleKey.currentContext!.findRenderObject() as RenderBox)
            .size
            .height;
        setState(() {});
      });
    }

    return Container(
      color: Colors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            key: titleKey,
            width: 60,
            child: Center(
              child: Wrap(
                children: [
                  DSText(
                    data: "我是标题",
                    style: TextStyle(fontSize: 14),
                  )
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              constraints: BoxConstraints(
                minHeight: titleHeight
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      key: fieldKey,
                      maxLines: null,
                      style: TextStyle(fontSize: 13),
                      decoration: InputDecoration(
                        isDense: true,
                          hintStyle: TextStyle(fontSize: 14),
                          border: InputBorder.none,
                          hintText: widget.hint,
                        contentPadding: EdgeInsets.zero
                      ),

                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
