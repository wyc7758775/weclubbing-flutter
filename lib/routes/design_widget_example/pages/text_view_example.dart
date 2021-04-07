import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

///
mixin TextViewExampleStyles {
  ///
  DSViewStyles get containerStyles => DSViewStyles(
        flexDirection: DSViewStylesFlexDirection.column,
        justifyContent: DSViewStylesJustifyContent.spaceBetween,
        alignItems: DSViewStylesAlignItems.flexStart,
        width: double.infinity,
        height: 600,
        paddingHorizontal: 20,
      );

  ///
  DSTextViewStyles get customTextStyles => DSTextViewStyles(
        color: Colors.green,
        backgroundColor: Colors.transparent,
        letterSpacing: 10,
        wordSpacing: 10,
        lineHeight: 2,
        fontSize: 24,
        fontStyle: DSTextViewFontStyle.italic,
        fontWeight: DSTextViewFontWeight.fw900,
        baseline: DSTextViewBaseLine.ideographic,
        textAlign: DSTextViewTextAlign.center,
        textDecorationLine: DSTextViewDecorationLine.underline,
        textDecorationStyle: DSTextViewDecorationStyle.wavy,
        textDecorationColor: Colors.red,
        textDirection: TextViewTextDirection.rtl,
        wrap: DSTextViewWrap.wrap,
        overflow: DSTextViewOverflow.ellipsis,
        maxLines: 3,
      );
}

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetTextViewExample)
class TextViewExample extends GetView<dynamic> with TextViewExampleStyles {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        title: 'TextView 文字视图',
        leftArrow: true,
        safeAreaInsetTop: true,
      ),
      body: SingleChildScrollView(
        child: DSView(
          styles: super.containerStyles,
          children: [
            /// 超大标题
            /// Bold 17pt 26H 600
            const DSTextView(
              text: 't1( 超大标题 超大标题 Bold 17pt 26H 600)',
              type: DSTextViewType.t10,
            ),

            /// 导航栏的文字
            /// Medium 17pt 26H 500
            const DSTextView(
              text: 't9(导航栏的文字 Medium 17pt 26H 500)',
              type: DSTextViewType.t9,
            ),

            /// 模块标题
            /// Bold 16pt 24H 600
            const DSTextView(
              text: 't8(模块标题 Bold 16pt 24H 600)',
              type: DSTextViewType.t8,
            ),

            /// 着重强调文字+列表标题
            /// Medium 16pt 24H 500
            const DSTextView(
              text: 't7(着重强调文字+列表标题 Medium 16pt 24H 500)',
              type: DSTextViewType.t7,
            ),

            /// 小模块标题+正文强调+重点阅读
            /// Bold 14pt 22H 600
            const DSTextView(
              text: 't6(小模块标题+正文强调+重点阅读 Bold 14pt 22H 600)',
              type: DSTextViewType.t6,
            ),

            /// 正文1 信息较多且需要多呈现时的正文使用
            /// Medium 14pt 22H 500
            const DSTextView(
              text: 't5(正文1 信息较多且需要多呈现时的正文使用 Medium 14pt 22H 500)',
              type: DSTextViewType.t5,
            ),

            /// 正文2 信息较多且需要多呈现时的正文使用
            /// Regular 14pt 22H 400
            const DSTextView(
              text: 't4(正文2 信息较多且需要多呈现时的正文使用 Regular 14pt 22H 400)',
              type: DSTextViewType.t4,
            ),

            /// 辅助文字1 对主题进行释意的文字+协议条款文字等
            /// Medium 12pt 20H 500
            const DSTextView(
              text: 't3(辅助文字1 对主题进行释意的文字+协议条款文字等 Medium 12pt 20H 500)',
              type: DSTextViewType.t3,
            ),

            /// 辅助文字2 日期+辅助阅读展示
            /// Medium 11pt 17H 500
            const DSTextView(
              text: 't2(辅助文字2 日期+辅助阅读展示 Medium 11pt 17H 500)',
              type: DSTextViewType.t2,
            ),

            /// 辅助文字3 最小阅读文字
            /// Medium 10pt 15H 500
            const DSTextView(
              text: 't1(辅助文字3 最小阅读文字 Medium 10pt 15H 500)',
              type: DSTextViewType.t1,
            ),

            /// 24pt
            DSTextView(
              text:
                  'TextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextView',
              styles: super.customTextStyles,
            ),
          ],
        ),
      ),
    );
  }
}
