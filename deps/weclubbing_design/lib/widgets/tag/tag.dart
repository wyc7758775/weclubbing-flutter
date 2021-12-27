import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

import '../../weclubbing_design.dart';

/// 标签
class DSTag extends StatelessWidget {
  /// 构造
  DSTag({
    Key? key,
    this.title = "",
    this.showDel = false,
    this.child,
    this.click,
    this.delClick,
    this.isFold = true,
    this.disable = true,
    this.icon,
  }) : super(key: key);

  /// 展示文字
  String title;

  /// 子组件
  Widget? child;

  /// 是否超过字数折叠
  bool isFold;

  /// 是否展示删除按钮
  bool showDel;

  /// 是否可点击
  bool disable;

  /// 组件点击
  Function? click;

  /// 删除按钮点击
  Function? delClick;

  /// 删除按钮
  IconData? icon;

  /// 折叠字数
  final int count = 7;

  @override
  Widget build(BuildContext context) {
    final tagThemeData = DSTagTheme.of(context);

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        String tempT = isFold
            ? (math.min(count, title.length) == count
                ? title.substring(0, count)
                : title)
            : title;

        TextStyle textStyle = tagThemeData.titleStyle!;

        if (!disable) {
          textStyle = textStyle.copyWith(color: const Color(0xffDADEE2));
        }

        TextPainter textPainter = calculateText(
            context,
            tempT,
            textStyle.fontSize!,
            textStyle.fontWeight!,
            constraints.maxWidth,
            1);

        double titleWidth = textPainter.width;

        double delSize = textPainter.height;

        /// 使用DSTouchable影响自身布局，在本组件不适用，改用GestureDetector

        return Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            DSTouchable(
              onPress: () {
                if (click != null && disable) {
                  click!();
                }
              },
              child: Container(
                padding: tagThemeData.padding,
                width: titleWidth +
                    tagThemeData.padding!.left +
                    tagThemeData.padding!.right +
                    tagThemeData.borderWidth! * 2,
                decoration: BoxDecoration(
                  border: tagThemeData.borderWidth == 0
                      ? null
                      : Border.all(
                          color: !disable
                              ? const Color(0xffF1F2F5)
                              : tagThemeData.borderColor!,
                          width: tagThemeData.borderWidth!),
                  borderRadius: BorderRadius.all(
                      Radius.circular(tagThemeData.borderRadius!)),
                  color:
                      !disable ? tagThemeData.disableColor : tagThemeData.color,
                ),
                constraints: BoxConstraints(
                  minWidth: tagThemeData.minWidth!,
                  minHeight: tagThemeData.minHeight!,
                ),
                child: title == ""
                    ? child
                    : Center(
                        child: Container(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (!isFold)
                                Text(
                                  title,
                                  style: textStyle,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  textAlign: TextAlign.center,
                                )
                              else
                                Expanded(
                                    child: Text(
                                  title,
                                  style: textStyle,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  textAlign: TextAlign.center,
                                ))
                            ],
                          ),
                        ),
                      ),
              ),
            ),
            if (showDel)
              Positioned(
                  right: -delSize / 3,
                  top: -delSize / 3,
                  height: delSize,
                  width: delSize,
                  child: GestureDetector(
                    onTap: () {
                      if (delClick != null) {
                        delClick!();
                      }
                    },
                    child: Icon(
                      icon ?? Icons.close,
                      size: delSize,
                      color: tagThemeData.delColor!,
                    ),
                    // child: Container(
                    //   child: CustomPaint(
                    //     painter: BubbleCanvas(
                    //       width: delSize,
                    //       height: delSize,
                    //       color: tagThemeData.color!,
                    //     ),
                    //   ),
                    // ),
                  ))
          ],
        );
      },
    );
  }

  TextPainter calculateText(BuildContext context, String value, double fontSize,
      FontWeight fontWeight, double maxWidth, int maxLines) {
    value = filterText(value);
    TextPainter painter = TextPainter(

        ///AUTO：华为手机如果不指定locale的时候，该方法算出来的文字高度是比系统计算偏小的。
        locale: Localizations.localeOf(context),
        maxLines: maxLines,
        textDirection: TextDirection.ltr,
        text: TextSpan(
            text: value,
            style: TextStyle(
              fontWeight: fontWeight,
              fontSize: fontSize,
            )));
    painter.layout(maxWidth: maxWidth);

    ///文字的宽度:painter.width
    return painter;
  }

  String filterText(String text) {
    String tag = '<br>';
    while (text.contains('<br>')) {
      text = text.replaceAll(tag, '\n\n');
    }
    return text;
  }
}

class BubbleCanvas extends CustomPainter {
  double width;
  double height;
  Color color;

  ///
  BubbleCanvas({
    required this.width,
    required this.height,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Path path = Path();
    final paint = Paint()
      ..isAntiAlias = true
      ..strokeWidth = 0.0
      ..style = PaintingStyle.fill
      ..color = color
      ..invertColors = false;

    path.lineTo(0, height / 3);
    path.arcTo(
        Rect.fromCircle(center: Offset(0, height), radius: 1.9 * width / 3),
        -math.pi / 2,
        90 * math.pi / 180,
        true);
    path.lineTo(0, height);

    path.close();

    canvas.drawPath(path, paint);

    paint.strokeWidth = 3;
    paint.color = Colors.black;
    canvas.drawLine(Offset(width / 4, height / 4),
        Offset(3 * width / 4, 3 * height / 4), paint);
    canvas.drawLine(Offset(3 * width / 4, height / 4),
        Offset(width / 4, 3 * height / 4), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
