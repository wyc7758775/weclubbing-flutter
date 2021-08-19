import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/badge/badge.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

// todo: 没有嵌入主题，没有相应的规范，只能等待设计出完之后再加入主题当中吧
/// sku输入框类型
enum SKUFieldType {
  /// 左建名右值
  leftRight,

  /// 上建名下值
  topBottom,

  /// 一条线
  line
}

/// sku输入框
// ignore: must_be_immutable
class SKUField extends StatefulWidget {
  ///
  SKUField(this.title,
      {Key? key,
      this.placeholdText = '',
      this.type = SKUFieldType.leftRight,
      this.isShowLaber = false,
      this.laberText = '名片商城收益 0.00'})
      : super(key: key);

  /// 键名name
  String? title;

  /// placeholdText
  String? placeholdText;

  /// 类型
  SKUFieldType? type;

  /// laberText 输入框下面的文本 包含零售价当前收益的情况和参考价的字条介绍
  String? laberText;

  /// 是否展示输入框西下面的内容
  bool isShowLaber;

  @override
  _SKUFieldState createState() => _SKUFieldState();
}

class _SKUFieldState extends State<SKUField> {
  @override
  Widget build(BuildContext context) {
    // final fieldThemeData = DSFieldTheme.of(context);

    final Map<SKUFieldType, Widget> wraps = {
      SKUFieldType.leftRight: _buildLeftRightBox(context),
      SKUFieldType.topBottom: _buildTopBottomBox(context),
    };

    if (widget.type == SKUFieldType.line) {
      return _buildLineBox(context);
    }
    return SizedBox(
      width: MediaQuery.of(context).size.width / 2 - 16,
      child: wraps[widget.type] ?? const SizedBox.shrink(),
    );
  }

  /// 占据一行
  Widget _buildLineBox(BuildContext context) {
    return SizedBox(
        width: MediaQuery.of(context).size.width - 16,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                DSText(data: widget.title),
                DSBadge(
                  content: widget.laberText.toString(),
                  textStyle: const TextStyle(color: Color(0xff2E6DFF)),
                  color: const Color(0x112E6DFF),
                ),
              ],
            ),
            _buildInput(context)
          ],
        ));
  }

  /// 左右对称的输入框box
  Widget _buildLeftRightBox(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: 40,
              child: DSText(
                data: widget.title,
              ),
            ),
            const SizedBox(width: 4),
            _buildInput(context)
          ],
        ),
        if (widget.isShowLaber)
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: DSBadge(
              content: widget.laberText.toString(),
              textStyle: const TextStyle(color: Color(0xff2E6DFF)),
              color: const Color(0x112E6DFF),
            ),
          )
      ],
    );
  }

  /// 上下输入框box
  Widget _buildTopBottomBox(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          border: Border.all(color: DSColors.black12, width: 0.1),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            DSText(
              data: widget.title,
            ),
            const SizedBox(
              height: 4,
            ),
            _buildInput(context)
          ],
        ));
  }

  /// 输入框
  Widget _buildInput(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 2 - 60,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: DSColors.black12,
            width: 0.5,
          )),
      child: TextField(
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            hintText: widget.placeholdText,
            enabledBorder: InputBorder.none,
            isDense: true,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            hintStyle: const TextStyle(fontSize: 13),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: DSColors.primaryColor))),
        onChanged: (details) {},
      ),
    );
  }
}
