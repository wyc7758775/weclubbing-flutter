import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'dart:math' as math;

/// 输入框
class DSFieldBase extends StatefulWidget {
  ///
  DSFieldBase({
    Key? key,
    this.title = "",
    this.value,
    this.hint,
    this.maxLine,
    this.keyName,
    this.maxLength,
    this.focusNode,
    this.showError = false,
    this.isRequired = false,
  }) : super(key: key);

  /// 标题
  String title;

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

  /// 是否显示错误信息
  bool showError;

  /// 是否必填
  bool isRequired;

  /// 焦点控制器
  FocusNode? focusNode;

  /// 获取焦点
  Function? focus;

  /// 失去焦点
  Function? blur;

  @override
  _DSFieldBaseState createState() => _DSFieldBaseState();
}

class _DSFieldBaseState extends State<DSFieldBase> {
  GlobalKey titleKey = GlobalKey();
  GlobalKey fieldKey = GlobalKey();

  double titleHeight = 14;
  double fieldHeight = 0;

  String? title;
  
  TextEditingController controller = TextEditingController();

  FocusNode focusNode = FocusNode();

  bool showError = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    showError = widget.showError;

    Future.delayed(Duration.zero,(){
      fieldHeight = (fieldKey.currentContext!.findRenderObject() as RenderBox).size.height;
      setState(() {

      });
    });

    if (widget.focusNode != null) {
      focusNode = widget.focusNode!;
    }
    focusNode.addListener(() {
      if (focusNode.hasFocus && widget.focus != null) {
        widget.focus!();
      } else {
        if (widget.blur != null) {
          widget.blur!();
        }
        if(getErrorStr().isNotEmpty){
          showError = true;
          setState(() {

          });
        }
      }
    });

  }

  void setValue(){
    if(fieldHeight != 0){
      controller.text = widget.value??"";
    }else{
      Future.delayed(Duration(microseconds: 50),(){
        setValue();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    
    if (title != widget.title) {
      title = widget.title;
      Future.delayed(const Duration(microseconds: 50), () {
        titleHeight = (titleKey.currentContext!.findRenderObject() as RenderBox)
            .size
            .height;
        setState(() {});
      });
    }
    if(widget.value != controller.text){
      setValue();
    }

    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 7.5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if(widget.title.isNotEmpty)
            Container(
              key: titleKey,
              constraints: BoxConstraints(
                minHeight: math.max(titleHeight, fieldHeight)
              ),
              width: 60,
              child: Center(
                child: Wrap(
                  children: [
                    DSText(
                      data: widget.title,
                    )
                  ],
                ),
              ),
            ),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(left: widget.title.isNotEmpty ? 20 : 0),
              constraints: BoxConstraints(
                minHeight: titleHeight
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          focusNode: focusNode,
                          controller: controller,
                          key: fieldKey,
                          maxLines: null,
                          decoration: InputDecoration(
                            isDense: true,
                              border: InputBorder.none,
                              hintText: widget.hint,
                            contentPadding: EdgeInsets.zero
                          ),
                        ),
                      ),
                    ],
                  ),
                  if(showError)
                    Container(
                      child: DSText(
                        data: getErrorStr(),
                        style: TextStyle(color: Color(0xffFF3B30),fontSize: 12),
                      ),
                    )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String getErrorStr(){
    String msg = "";
    if(controller.text.isEmpty && widget.isRequired){
      msg = "必填项不得为空";
    }else if(widget.maxLength !=  null && controller.text.length > widget.maxLength!){
      msg = "${widget.keyName ?? ""}${"最多可输入${widget.maxLength!}字"}";
    }
    return msg;
  }
}
