import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route/get_x_route.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/text_view/text_view_types.dart';

import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

///
mixin TextViewExampleStyles {
  ///
  ViewStyles get containerStyles => ViewStyles(
        layout: StylesheetLayoutStyles(
          flexDirection: StylesheetFlexDirection.column,
          justifyContent: StylesheetJustifyContent.spaceBetween,
          alignItems: StylesheetAlignItems.flexStart,
          width: double.infinity,
          height: 600,
          paddingHorizontal: 20,
        ),
      );

  ///
  TextViewStyles get customTextStyles => TextViewStyles(
        color: Colors.green,
        backgroundColor: Colors.transparent,
        letterSpacing: 10,
        wordSpacing: 10,
        lineHeight: 2,
        fontSize: 24,
        fontStyle: TextViewFontStyle.italic,
        fontWeight: TextViewFontWeight.fw900,
        baseline: TextViewBaseLine.ideographic,
        textAlign: TextViewTextAlign.center,
        textDecorationLine: TextViewDecorationLine.underline,
        textDecorationStyle: TextViewDecorationStyle.wavy,
        textDecorationColor: Colors.red,
        writingDirection: TextViewWritingDirection.rtl,
        wrap: TextViewWrap.wrap,
        overflow: TextViewOverflow.ellipsis,
        maxLines: 3,
      );
}

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetTextViewExample)
class TextViewExample extends GetView<dynamic> with TextViewExampleStyles {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: SingleChildScrollView(
        child: View(
          styles: super.containerStyles,
          children: [
            /// 超大标题
            /// Bold 17pt 26H 600
            const TextView(
              text: 't1( 超大标题 超大标题 Bold 17pt 26H 600)',
              type: TextViewType.t10,
            ),

            /// 导航栏的文字
            /// Medium 17pt 26H 500
            const TextView(
              text: 't9(导航栏的文字 Medium 17pt 26H 500)',
              type: TextViewType.t9,
            ),

            /// 模块标题
            /// Bold 16pt 24H 600
            const TextView(
              text: 't8(模块标题 Bold 16pt 24H 600)',
              type: TextViewType.t8,
            ),

            /// 着重强调文字+列表标题
            /// Medium 16pt 24H 500
            const TextView(
              text: 't7(着重强调文字+列表标题 Medium 16pt 24H 500)',
              type: TextViewType.t7,
            ),

            /// 小模块标题+正文强调+重点阅读
            /// Bold 14pt 22H 600
            const TextView(
              text: 't6(小模块标题+正文强调+重点阅读 Bold 14pt 22H 600)',
              type: TextViewType.t6,
            ),

            /// 正文1 信息较多且需要多呈现时的正文使用
            /// Medium 14pt 22H 500
            const TextView(
              text: 't5(正文1 信息较多且需要多呈现时的正文使用 Medium 14pt 22H 500)',
              type: TextViewType.t5,
            ),

            /// 正文2 信息较多且需要多呈现时的正文使用
            /// Regular 14pt 22H 400
            const TextView(
              text: 't4(正文2 信息较多且需要多呈现时的正文使用 Regular 14pt 22H 400)',
              type: TextViewType.t4,
            ),

            /// 辅助文字1 对主题进行释意的文字+协议条款文字等
            /// Medium 12pt 20H 500
            const TextView(
              text: 't3(辅助文字1 对主题进行释意的文字+协议条款文字等 Medium 12pt 20H 500)',
              type: TextViewType.t3,
            ),

            /// 辅助文字2 日期+辅助阅读展示
            /// Medium 11pt 17H 500
            const TextView(
              text: 't2(辅助文字2 日期+辅助阅读展示 Medium 11pt 17H 500)',
              type: TextViewType.t2,
            ),

            /// 辅助文字3 最小阅读文字
            /// Medium 10pt 15H 500
            const TextView(
              text: 't1(辅助文字3 最小阅读文字 Medium 10pt 15H 500)',
              type: TextViewType.t1,
            ),

            /// 24pt
            TextView(
              text:
                  'TextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextView',
              styles: super.customTextStyles,
            ),
          ],
        ),
      ),
    ));
  }
}
