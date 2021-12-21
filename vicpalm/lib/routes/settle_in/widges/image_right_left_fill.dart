import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 入驻展示信息，纯展示，左边图片，文本，右边文本
/// * [imagePath]  类型：String 图片本地路径
/// * [rightText]  类型：String右边文本
/// * [leftText]  类型：String左边文本
/// * [height]  类型：double 行高默认50
/// * [paddingRight] 类型：double，默认s16
/// * [paddingRight] 类型：double，默认s16
/// * [paddingBox] 类型：double图标和文字间距，默认s12
/// * [rightStyle]  类型 TextStyle
/// * [leftStyle] 类型 TextStyle
class ImageRightLeftFill extends StatelessWidget {
  ///
  const ImageRightLeftFill(
      {Key? key,
      this.imagePath,
      this.rightText = "",
      this.leftText,
      this.height = 50,
      this.imageSize = 20,
      this.paddingLeft,
      this.paddingRight,
      this.paddingBox,
      this.hintStyle,
      this.leftStyle,
      this.hintText = "请输入",
      this.defaultText,
      this.textInputType = TextInputType.text,
      this.examineStatus = false,
      this.warnText = "",
      this.onChanged,
      required this.textController})
      : super(key: key);

  ///图片路径
  final String? imagePath;

  ///右边值
  final String? rightText;

  ///左边值
  final String? leftText;

  ///图片高宽
  final double? imageSize;

  ///高度
  final double? height;

  ///左边距
  final double? paddingLeft;

  ///右边距
  final double? paddingRight;

  ///右边距
  final double? paddingBox;

  ///提示文本
  final String? hintText;

  ///默认文本
  final String? defaultText;

  ///
  final TextStyle? hintStyle;

  ///
  final TextStyle? leftStyle;

  ///
  final TextInputType textInputType;

  ///
  ///控制器
  final TextEditingController? textController;

  ///审核中
  final bool? examineStatus;

  ///警告信息
  final String? warnText;

  ///
  final Function? onChanged;
  @override
  Widget build(BuildContext context) {
    ///如果不传就用默认的
    final pRight = paddingRight ?? 0;
    final pLeft = paddingLeft ?? 0;
    final pBox = paddingBox ?? context.wbSize.s12;
    final lStyle = leftStyle ?? context.t12;
    final rStyle = hintStyle ?? context.t12;
    return Container(
      padding: EdgeInsets.only(left: pLeft, right: pRight),
      height: height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              if (imagePath != null && imagePath != "")
                Row(
                  children: [
                    DSImage.asset(imagePath!,
                        width: imageSize, height: imageSize),
                    SizedBox(width: pBox),
                  ],
                ),
              SizedBox(
                  width: 190,
                  child: Row(
                    children: [
                      Text(
                        "$leftText",
                        style: lStyle,
                      ),
                      const SizedBox(width: 8),
                      if (warnText != "")
                        DSTouchable(
                          onPress: () {
                            DSDialog.show(
                                titleText: "拒绝理由",
                                titleTextStyle: context.t12.color_red(context),
                                messageText: warnText,
                                cancelText: null,
                                onConfirm: () {
                                  /// 直接调起支付
                                });
                          },
                          child: Row(
                            children: [
                              DSImage.asset(
                                "assets/images/settlein/icon_circle_question.png",
                                width: 14,
                                height: 14,
                              ),
                              const SizedBox(width: 6),
                              Text("查看拒绝理由",
                                  style: context.t11.color_red(context))
                            ],
                          ),
                        ),
                      if (examineStatus == true)
                        Text("审核中", style: context.t11.color_red(context))
                    ],
                  ))
            ],
          ),
          SizedBox(
            ///限制宽度
            width: 100,
            child: TextField(
              controller: textController,
              maxLines: 1,
              maxLength: 20,
              textAlign: TextAlign.end,
              style: rStyle,
              keyboardType: textInputType,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                hintText: hintText,
                counterText: '',
                hintStyle: rStyle,
                border: const OutlineInputBorder(
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) {
                ///
                if (onChanged != null) {
                  onChanged!(val);
                }
              },
            ),
          )
        ],
      ),
    );
  }
}
