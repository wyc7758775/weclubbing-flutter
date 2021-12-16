import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/12/15 17:23
/// 说明: 第一种输入框类型
class InputItemFirst extends StatelessWidget {
  /// 第一种输入框类型
  const InputItemFirst({
    this.img = "assets/images/card/tempCard/icon_manager-head.png",
    this.height = 48,
    this.hint = "标签",
    this.hintText = "请输入",
    this.isRequired = true,
    this.isBorder = true,
    this.keyboardType,
    this.inputFormatters,
    this.maxLines = 1,
    this.controller,
    Key? key,
  }) : super(key: key);

  /// 图片路径
  final String img;

  /// 高
  final double height;

  /// 提示
  final String hint;

  /// 输入框提示内容
  final String hintText;

  /// 是否是必填
  final bool isRequired;

  /// 是否显示下划线
  final bool isBorder;

  /// 键盘类型
  final TextInputType? keyboardType;

  /// 输入限制
  final List<TextInputFormatter>? inputFormatters;

  /// 显示的行数
  final int maxLines;

  /// 输入框控制器
  final TextEditingController? controller;

  /// 边框
  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    // borderSide: BorderSide(
    //   color: Colors.grey,
    // ),
    borderSide: BorderSide.none,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.only(
        left: context.wbSize.s12,
        right: context.wbSize.s12,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: isBorder
              ? BorderSide(color: context.color_f1f2f5)
              : BorderSide.none,
        ),
      ),
      child: Row(
        children: [
          Image.asset(
            img,
            width: 20,
            height: 20,
          ),
          SizedBox(
            width: context.wbSize.s12,
          ),
          Text(
            hint,
            style: const TextStyle(),
          ),
          if (isRequired)
            Text(
              "*",
              style: context.t14.color_red(context),
            ),
          const SizedBox(
            width: 12,
          ),
          Expanded(
            child: TextField(
              controller: controller, //控制器
              // style: TextStyle(
              //   fontSize: 14,
              //   color: Colors.black87,
              // ), //文字大小、颜色
              maxLines: maxLines, //最多多少行
              minLines: 1, //最少多少行
              textAlign: TextAlign.start,
              textDirection: TextDirection.rtl,
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,
              decoration: InputDecoration(
                hintTextDirection: TextDirection.rtl,
                hintText: hintText,
                hintStyle: context.t14.color_858c96(context),
                fillColor: Colors.transparent, //背景颜色，必须结合filled: true,才有效
                filled: true, //重点，必须设置为true，fillColor才有效
                isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                contentPadding: const EdgeInsets.symmetric(
                    // horizontal: 8,
                    // vertical: 10,
                    ), //内容内边距，影响高度
                border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                focusedBorder: _outlineInputBorder,
                enabledBorder: _outlineInputBorder,
                disabledBorder: _outlineInputBorder,
                focusedErrorBorder: _outlineInputBorder,
                errorBorder: _outlineInputBorder,
              ),
              onChanged: (value) {
                // _editController.addAddr = value;
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// create by 韦斌 on 2021/12/15 17:34
/// 说明: 第二种输入框类型
class InputItemSecond extends StatelessWidget {
  /// 第一种输入框类型
  const InputItemSecond({
    this.img = "assets/images/card/tempCard/icon_manager-head.png",
    this.height = 48,
    this.hint = "标签",
    this.hintText = "请输入",
    this.isBorder = true,
    this.keyboardType,
    this.inputFormatters,
    this.maxLines = 1,
    this.controller,
    Key? key,
  }) : super(key: key);

  /// 图片路径
  final String img;

  /// 高
  final double height;

  /// 提示
  final String hint;

  /// 输入框提示内容
  final String hintText;

  /// 是否显示下划线
  final bool isBorder;

  /// 键盘类型
  final TextInputType? keyboardType;

  /// 输入限制
  final List<TextInputFormatter>? inputFormatters;

  /// 显示的行数
  final int maxLines;

  /// 输入框控制器
  final TextEditingController? controller;

  /// 边框
  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    // borderSide: BorderSide(
    //   color: Colors.grey,
    // ),
    borderSide: BorderSide.none,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.only(
        left: context.wbSize.s12,
        right: context.wbSize.s12,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: isBorder
              ? BorderSide(color: context.color_f1f2f5)
              : BorderSide.none,
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: context.wbSize.copyWith(s2: 80).s2,
            child: Text(
              hint,
              style: context.t14,
            ),
          ),
          const SizedBox(
            width: 12,
          ),
          Expanded(
            child: TextField(
              controller: controller, //控制器
              // style: TextStyle(
              //   fontSize: 14,
              //   color: Colors.black87,
              // ), //文字大小、颜色
              maxLines: maxLines, //最多多少行
              minLines: 1, //最少多少行
              textAlign: TextAlign.start,
              // textDirection: TextDirection.rtl,
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,
              decoration: InputDecoration(
                // hintTextDirection: TextDirection.rtl,
                hintText: hintText,
                hintStyle: context.t14.color_858c96(context),
                fillColor: Colors.transparent, //背景颜色，必须结合filled: true,才有效
                filled: true, //重点，必须设置为true，fillColor才有效
                isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                contentPadding: const EdgeInsets.symmetric(
                    // horizontal: 8,
                    // vertical: 10,
                    ), //内容内边距，影响高度
                border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                focusedBorder: _outlineInputBorder,
                enabledBorder: _outlineInputBorder,
                disabledBorder: _outlineInputBorder,
                focusedErrorBorder: _outlineInputBorder,
                errorBorder: _outlineInputBorder,
              ),
              onChanged: (value) {
                // _editController.addAddr = value;
              },
            ),
          ),
        ],
      ),
    );
  }
}
