import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// create by 韦斌 on 2021/11/16 11:16
/// 说明: 基础输入框
class BasicInputPage extends StatelessWidget {
  /// 基础输入框
  BasicInputPage({
    this.hintText = "请输入",
    this.enabled = true,
    this.keyboardType,
    this.inputFormatters,
    this.maxLines = 4,
    this.maxLength = 40,
    this.controller,
    Key? key,
  }) : super(key: key);

  /// 提示文字
  String hintText;

  /// 是否禁止输入
  bool enabled;

  /// 键盘类型
  TextInputType? keyboardType;

  /// 限制
  List<TextInputFormatter>? inputFormatters;

  /// 最大行数
  int maxLines = 3;

  /// 最大长度
  int maxLength = 40;

  /// 控制器
  TextEditingController? controller;

  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    // borderSide: BorderSide(
    //   color: Colors.grey,
    // ),
    borderSide: BorderSide.none,
  );

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: EdgeInsets.only(
          left: DSCommonStyles.spacingXs,
          right: DSCommonStyles.spacingXs,
        ),
        decoration: BoxDecoration(
          color: DSColors.color_F2,
          // borderRadius: BorderRadius.circular(5),
          border: Border(
            bottom: BorderSide(
              color: DSColors.borderColor,
            ),
          ),
        ),
        child: TextField(
          controller: controller, //控制器
          enabled: enabled,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black87,
          ), //文字大小、颜色
          maxLines: maxLines, //最多多少行
          // minLines: 1, //最少多少行
          maxLength: maxLength,
          textAlign: TextAlign.start,
          // textDirection: TextDirection.rtl,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,

          decoration: InputDecoration(
            // hintTextDirection: TextDirection.rtl,
            hintText: hintText,
            hintStyle: const TextStyle(
              fontSize: 14,
            ),
            fillColor: Colors.transparent, //背景颜色，必须结合filled: true,才有效
            filled: true, //重点，必须设置为true，fillColor才有效
            isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
            contentPadding: const EdgeInsets.symmetric(
              // horizontal: 8,
              vertical: 10,
            ), //内容内边距，影响高度
            border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
            focusedBorder: _outlineInputBorder,
            enabledBorder: _outlineInputBorder,
            disabledBorder: _outlineInputBorder,
            focusedErrorBorder: _outlineInputBorder,
            errorBorder: _outlineInputBorder,
          ),
          onChanged: (value) {},
        ),
      ),
    );
  }
}
