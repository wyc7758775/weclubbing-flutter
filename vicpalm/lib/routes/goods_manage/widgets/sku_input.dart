import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/widgets/badge/badge.dart';
import 'package:weclubbing_design/widgets/divider/divider.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

import 'package:weclubbing_design/widgets/text_input_formatter/text_input_formatter.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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
      this.laberText = '',
      this.inputFormatters,
      this.enabled = true,
      this.onChanged, this.textEditingController})
      : super(key: key);

  /// 键名name
  String? title;

  /// placeholdText
  String? placeholdText;

  /// 类型
  SKUFieldType? type;

  /// laberText 输入框下面的文本 包含零售价当前收益的情况和参考价的字条介绍
  String? laberText;

  /// 是否禁用
  bool enabled;

  /// 是否展示输入框西下面的内容
  bool isShowLaber;

  /// 输入格式约束，默认为金额约束，库存（stock）和重量（weight）例外则传入
  List<TextInputFormatter>? inputFormatters;

  ///
  final ValueChanged<String>? onChanged;

  ///
  final TextEditingController? textEditingController;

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
      width: 160,
      child: wraps[widget.type] ?? const SizedBox.shrink(),
    );
  }

  /// 占据一行
  Widget _buildLineBox(BuildContext context) {
    return Container(
        width: double.infinity,
        padding: EdgeInsets.all(context.wbSize.s10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: DSColors.color_EE, width: 1),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.title ?? "",
                      style: context.t13.color_27292b(context)),
                  SizedBox(height: context.wbSize.s8),
                  Text(widget.laberText ?? "",
                      style: context.t13.color_2e6dff(context)),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Text("¥", style: context.t13.color_27292b(context)),
                  SizedBox(width: context.wbSize.s8),
                  Expanded(
                    child: TextField(
                      controller: widget.textEditingController,
                      keyboardType: TextInputType.number,
                      style: context.t13.color_27292b(context),
                      enabled: widget.enabled,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        hintText: widget.placeholdText,
                        hintStyle: context.t13.color_grey3(context),
                        enabledBorder: InputBorder.none,
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.all(context.wbSize.s10),
                      ),
                      onChanged: widget.onChanged,
                      inputFormatters: widget.inputFormatters ??
                          [DSTextInputMaskFormatter(mask: '[999999].[99]')],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }

  /// 左右对称的输入框box
  Widget _buildLeftRightBox(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: DSColors.color_EE, width: 1),
          ),
          child: Row(
            children: [
              Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: context.wbSize.s10),
                child: Text(
                  widget.title ?? "",
                  style: context.t13.color_27292b(context),
                ),
              ),
              Container(
                width: 1,
                height: context.wbSize.s16,
                color: context.color_grey3,
              ),
              Expanded(
                child: TextField(
                  controller: widget.textEditingController,
                  keyboardType: TextInputType.number,
                  style: context.t13.color_27292b(context),
                  enabled: widget.enabled,
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    filled: true,
                    hintText: widget.placeholdText,
                    hintStyle: context.t13.color_grey3(context),
                    enabledBorder: InputBorder.none,
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.all(context.wbSize.s10),
                  ),
                  onChanged: widget.onChanged,
                  inputFormatters: widget.inputFormatters ??
                      [DSTextInputMaskFormatter(mask: '[999999].[99]')],
                ),
              ),
            ],
          ),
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
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: DSColors.color_EE, width: 1),
        ),
        padding: EdgeInsets.all(context.wbSize.s10),
        child: Column(
          children: [
            Text(
              widget.title ?? "",
              style: context.t13.color_27292b(context),
            ),
            const SizedBox(
              height: 4,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("¥", style: context.t13.color_27292b(context)),
                SizedBox(
                  width: 100,
                  child: TextField(
                    controller: widget.textEditingController,
                    keyboardType: TextInputType.number,
                    style: context.t13.color_27292b(context),
                    enabled: widget.enabled,
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      hintText: widget.placeholdText,
                      hintStyle: context.t13.color_grey3(context),
                      enabledBorder: InputBorder.none,
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.all(context.wbSize.s10),
                    ),
                    onChanged: widget.onChanged,
                    inputFormatters: widget.inputFormatters ??
                        [DSTextInputMaskFormatter(mask: '[999999].[99]')],
                  ),
                ),
              ],
            ),
          ],
        ));
  }
}
