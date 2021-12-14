import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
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
    this.arrowPress,
    this.examineStatus = false,
    this.warnText = "",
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

  ///
  final Function? arrowPress;

  ///审核中
  final bool? examineStatus;

  ///警告信息
  final String? warnText;
  @override
  Widget build(BuildContext context) {
    ///如果不传就用默认的
    final pRight = paddingRight ?? 0;
    final pLeft = paddingLeft ?? 0;
    final pBox = paddingBox ?? context.wbSize.s12;
    final lStyle = leftStyle ?? context.t12;
    final rStyle = rightStyle ?? context.t12;
    final rText = rightText ?? "";
    final lText = leftText ?? "";
    return Container(
      padding: EdgeInsets.only(left: pLeft, right: pRight),
      height: height,
      child: DSTouchable(
        onPress: () {
          if (arrowPress != null) {
            arrowPress!();
          }
        },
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
                          lText,
                          style: lStyle,
                        ),
                        const SizedBox(width: 8),
                        if (warnText != "")
                          DSTouchable(
                            onPress: () {
                              DSDialog.show(
                                  titleText: "拒绝理由",
                                  cancelText: null,
                                  messageText: warnText,
                                  onConfirm: () {
                                    /// 直接调起支付
                                  });
                            },
                            child: Row(
                              children: [
                                SizedBox(
                                  height: height,
                                ),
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
                    )),
              ],
            ),
            const Expanded(child: SizedBox()),
            Row(
              children: [
                Text(rText, style: rStyle),
                if (arrowRight == true)
                  DSTouchable(
                      child: Row(
                    children: [
                      const SizedBox(width: 6),
                      Icon(Icons.keyboard_arrow_right,
                          color: context.color_858c96, size: 20),
                    ],
                  )),
              ],
            )
          ],
        ),
      ),
    );
  }
}
