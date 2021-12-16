import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/widgets/text_input_formatter/text_input_formatter.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// sku输入框
// ignore: must_be_immutable
class BatchSkuField extends StatefulWidget {
  ///
  BatchSkuField(this.title,
      {Key? key,
      this.hintText = '',
      this.isPriceType = true,
      this.onChanged, this.textEditingController})
      : super(key: key);

  /// 键名name
  late String title;

  /// hintText
  String? hintText;

  /// 是否是金额类型(只有库存不是金额类型)
  bool isPriceType;

  ///
  final ValueChanged<String>? onChanged;

  ///
  final TextEditingController? textEditingController;

  @override
  _BatchSkuFieldState createState() => _BatchSkuFieldState();
}

class _BatchSkuFieldState extends State<BatchSkuField> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: Row(
        children: [
          Text(widget.title, style: context.t14.color_27292b(context)),
          SizedBox(width: context.wbSize.s16),
          Container(width: 1, height: context.wbSize.s16, color: context.color_grey3),
          SizedBox(width: context.wbSize.s16),
          if (widget.isPriceType == true)
            Text("¥", style: context.t14.color_27292b(context)),
          Expanded(
              child: TextField(
                controller: widget.textEditingController,
                keyboardType: TextInputType.number,
                style: context.t13.color_27292b(context),
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  hintText: widget.hintText,
                  hintStyle: context.t13.color_grey3(context),
                  enabledBorder: InputBorder.none,
                  border: InputBorder.none,
                  isDense: true,
                ),
                onChanged: widget.onChanged,
                inputFormatters: [
                  if (widget.isPriceType)
                    DSTextInputMaskFormatter(mask: '[999999].[99]')
                  else
                    DSTextInputMaskFormatter(mask: '[999999]')
                ],
              ),
          ),
        ],
      ),
    );
  }
}
