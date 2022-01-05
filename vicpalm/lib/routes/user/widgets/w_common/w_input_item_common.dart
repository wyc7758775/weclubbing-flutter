import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/12/15 17:23
/// 说明: 第一种输入框类型
class InputItemFirst extends StatelessWidget {
  /// 第一种输入框类型
  InputItemFirst({
    this.img,
    this.padding,
    this.height = 48,
    this.hint = "标签",
    this.isRequired = false,
    this.isBorder = true,
    this.rightIcon,
    this.right,
    Key? key,
  }) : super(key: key);

  /// 图片路径
  String? img;

  /// 边距
  final EdgeInsetsGeometry? padding;

  /// 高
  final double height;

  /// 提示
  final String hint;

  /// 是否是必填
  final bool isRequired;

  /// 是否显示下划线
  final bool isBorder;

  /// 右边Icon视图
  Widget? rightIcon;

  /// 右边视图
  Widget? right;

  /// 边框
  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    // borderSide: BorderSide(
    //   color: Colors.grey,
    // ),
    borderSide: BorderSide.none,
  );

  ///
  InputItemFirst.input({
    Key? key,
    this.img,
    this.padding,
    this.height = 48,
    this.hint = "标签",
    String hintText = "请输入",
    TextStyle? style,
    TextStyle? hintStyle,
    this.isBorder = true,
    this.isRequired = true,
    this.rightIcon,
    this.right,
    bool? enabled,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    required TextEditingController controller,
  }) : super(key: key) {
    right = Expanded(
      child: TextField(
        controller: controller, //控制器
        enabled: enabled,
        style: style, //文字大小、颜色
        maxLines: maxLines, //最多多少行
        minLines: 1, //最少多少行
        textAlign: TextAlign.start,
        textDirection: TextDirection.rtl,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          hintTextDirection: TextDirection.rtl,
          hintText: hintText,
          hintStyle: hintStyle,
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
        onChanged: (value) {},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: padding ??
          EdgeInsets.only(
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (img != null)
                Padding(
                  padding: EdgeInsets.only(right: context.wbSize.s12),
                  child: Image.asset(
                    img!,
                    width: 20,
                    height: 20,
                  ),
                ),
              Text(
                hint,
                style: context.t15,
              ),
              if (isRequired)
                Text(
                  "*",
                  style: context.t14.color_red(context),
                ),
              const SizedBox(
                width: 12,
              ),
            ],
          ),
          right ?? Container(),
          if (rightIcon != null)
            Padding(
              padding: EdgeInsets.only(left: context.wbSize.s8),
              child: rightIcon,
            ),
        ],
      ),
    );
  }
}

/// create by 韦斌 on 2021/12/28 15:04
/// 说明: 第二种输入框类型
class InputItemSecond extends StatelessWidget {
  /// 第二种输入框类型
  InputItemSecond({
    this.padding,
    this.width = 80,
    this.height = 48,
    this.hint = "标签",
    this.isBorder = true,
    this.right,
    Key? key,
  }) : super(key: key);

  /// 边距
  final EdgeInsetsGeometry? padding;

  /// 宽
  final double width;

  /// 高
  final double height;

  /// 提示
  final String hint;

  /// 是否显示下划线
  final bool isBorder;

  /// 右边视图
  Widget? right;

  /// 边框
  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    // borderSide: BorderSide(
    //   color: Colors.grey,
    // ),
    borderSide: BorderSide.none,
  );

  ///
  InputItemSecond.input({
    Key? key,
    this.padding,
    this.width = 80,
    this.height = 48,
    this.hint = "标签",
    String hintText = "请输入",
    TextStyle? style,
    TextStyle? hintStyle,
    this.isBorder = true,
    bool? enabled,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    required TextEditingController controller,
  }) : super(key: key) {
    right = Expanded(
      child: TextField(
        controller: controller, //控制器
        enabled: enabled,
        style: style, //文字大小、颜色
        maxLines: maxLines, //最多多少行
        minLines: 1, //最少多少行
        textAlign: TextAlign.start,
        // textDirection: TextDirection.rtl,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          // hintTextDirection: TextDirection.rtl,
          hintText: hintText,
          hintStyle: hintStyle ?? const TextStyle(fontSize: 14),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: padding ??
          EdgeInsets.only(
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
            width: context.wbSize.copyWith(s2: width).s2,
            child: Text(
              hint,
              style: context.t14,
            ),
          ),
          const SizedBox(
            width: 12,
          ),
          right ?? Container(),
        ],
      ),
    );
  }
}
