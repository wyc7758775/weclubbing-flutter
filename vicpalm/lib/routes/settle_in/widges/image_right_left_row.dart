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
class ImageRightLeftRow extends StatelessWidget {
  ///
  const ImageRightLeftRow({
    Key? key,
    this.imagePath,
    this.rightText,
    this.leftText,
    this.height = 50,
    this.imageSize = 20,
    this.paddingLeft,
    this.paddingRight,
    this.paddingBox,
    this.rightStyle,
    this.leftStyle,
    this.arrowRight = false,
  }) : super(key: key);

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

  ///
  final TextStyle? rightStyle;

  ///
  final TextStyle? leftStyle;

  ///
  final bool? arrowRight;
  @override
  Widget build(BuildContext context) {
    ///如果不传就用默认的
    final pRight = paddingRight ?? context.wbSize.s16;
    final pLeft = paddingLeft ?? context.wbSize.s16;
    final pBox = paddingBox ?? context.wbSize.s12;
    final lStyle = leftStyle ?? context.t12;
    final rStyle = rightStyle ?? context.t12;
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
                width: 100,
                child: Text(
                  "$rightText",
                  style: lStyle,
                ),
              )
            ],
          ),
          Row(
            children: [
              SizedBox(
                ///限制宽度
                width: 176,
                child: Text("$leftText", style: rStyle),
              ),
              if (arrowRight == true)
                DSTouchable(
                    onPress: () {},
                    child: Row(
                      children: [
                        const SizedBox(width: 6),
                        Icon(Icons.arrow_forward_ios,
                            color: context.color_black, size: 12),
                      ],
                    )),
            ],
          )
        ],
      ),
    );
  }
}
