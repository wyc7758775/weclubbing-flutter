import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetTextExample,
)
class TextExample extends StatefulWidget {
  @override
  _TextExampleState createState() => _TextExampleState();
}

///
class _TextExampleState extends State<TextExample> {
  ///
  // bool _responsive = false;

  ///
  // FontWeight _fw = FontWeight.w400;

  // final List<FontWeight> _fws = [
  //   FontWeight.w100,
  //   FontWeight.w200,
  //   FontWeight.w300,
  //   FontWeight.w400,
  //   FontWeight.w500,
  //   FontWeight.w600,
  //   FontWeight.w700,
  //   FontWeight.w800,
  //   FontWeight.w900,
  // ];

  ///
  // double _fs = 10;
  //
  // List<int> _indexes = [2, 3];

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(builder: (_, __) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: const DSNavBar(
          titleText: 'Text 文本',
          showLeading: false,
        ),
        body: SingleChildScrollView(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  // const DSDivider(
                  //   text: 'Wechat Typography',
                  //   contentPosition: DSDividerContentTypes.left,
                  // ),
                  // const SizedBox(width: double.infinity, height: 16),
                  // ...renderWidgets(),
                  // const DSDivider(
                  //   text: 'Custom Wechat Typography',
                  //   contentPosition: DSDividerContentTypes.left,
                  // ),
                  // const SizedBox(width: double.infinity, height: 16),
                  // DSCell(
                  //   title: '是否响应式',
                  //   rightIconWidget: DSSwitch(
                  //     value: _responsive,
                  //     onChange: ({required bool value}) {
                  //       setState(() {
                  //         _responsive = value;
                  //       });
                  //     },
                  //   ),
                  // ),
                  // const SizedBox(width: double.infinity, height: 16),
                  // DSText(
                  //   text:
                  //       "响应式参数：\n\n设计稿宽度(width):${ScreenAdapter().screenDesignSize.width}\n\n设计稿高度(height):${ScreenAdapter().screenDesignSize.height}\n\n设计稿像素密度(pixelRatio):${ScreenAdapter().screenDesignSize.pixelRatio}\n\n设备宽度(screenWidth):${ScreenAdapter().screenWidth}\n\n设备高度(screenHeight):${ScreenAdapter().screenHeight}\n\n设备像素密度(screenPixelRatio):${ScreenAdapter().screenPixelRatio}\n\n系统字体缩放(textScaleFactor):${ScreenAdapter().textScaleFactor}\n\n宽度缩放系数(scaleWidth = screenWidth / width):${ScreenAdapter().scaleWidth}\n\n高度缩放系数(scaleHeight = screenHeight / height):${ScreenAdapter().scaleHeight}\n\n最小缩放系数(scaleMinimum = min(scaleWidth, scaleHeight)):${ScreenAdapter().scaleMinimum}",
                  // ),
                  // const SizedBox(width: double.infinity, height: 16),
                  // DSPicker(
                  //   level: 2,
                  //   data: [
                  //     List.generate(
                  //       92,
                  //       (index) {
                  //         final value = (index + 8).toString();
                  //         return DSPickerDataItem(name: value, value: value);
                  //       },
                  //     ),
                  //     List.generate(
                  //       9,
                  //       (index) {
                  //         final value = ((index + 1) * 100).toString();
                  //         return DSPickerDataItem(
                  //             name: value, value: index.toString());
                  //       },
                  //     ),
                  //   ],
                  //   title: "Custom Wechat Typography",
                  //   defaultIndexes: _indexes,
                  //   onChange: (
                  //     List<String?> values,
                  //     List<int> indexes,
                  //   ) {
                  //     setState(() {
                  //       if (values.isNotEmpty && values[0] != null) {
                  //         _fs = double.parse(values[0]!);
                  //       }
                  //       if (values.length > 1 &&
                  //           values[1] != null &&
                  //           int.parse(values[1]!) < _fws.length) {
                  //         _fw = _fws[int.parse(values[1]!)];
                  //       }
                  //       _indexes = indexes;
                  //     });
                  //   },
                  // ),
                  // const SizedBox(width: double.infinity, height: 16),
                  // DSText(
                  //   text:
                  //       '系统(FW:${_fw.toString().replaceFirst('FontWeight.w', '')},FS:$_fs)',
                  //   styles: DSTextStyles(
                  //     fontWeight: _fw,
                  //     fontSize: _fs,
                  //     color: Colors.black,
                  //   ),
                  // ),
                  // if (_responsive) ...[
                  //   const SizedBox(width: double.infinity, height: 16),
                  //   DSText(
                  //     text: '按宽度缩放(FS:${_fs.sw})',
                  //     styles: DSTextStyles(
                  //       fontWeight: _fw,
                  //       fontSize: _fs.sw,
                  //       color: Colors.black,
                  //     ),
                  //   ),
                  //   const SizedBox(width: double.infinity, height: 16),
                  //   DSText(
                  //     text: '按高度缩放(FS:${_fs.sh})',
                  //     styles: DSTextStyles(
                  //       fontWeight: _fw,
                  //       fontSize: _fs.sh,
                  //       color: Colors.black,
                  //     ),
                  //   ),
                  //   const SizedBox(width: double.infinity, height: 16),
                  //   DSText(
                  //     text: '按最小缩放(FS:${_fs.sm})',
                  //     styles: DSTextStyles(
                  //       fontWeight: _fw,
                  //       fontSize: _fs.sm,
                  //       color: Colors.black,
                  //     ),
                  //   ),
                  //   const SizedBox(width: double.infinity, height: 16),
                  //   DSText(
                  //     text:
                  //         '按像素比例字体缩放(FS:${_fs.sfsbpr} = pt + (pt * screenPixelRatio - pt * pixelRatio) / screenPixelRatio)',
                  //     styles: DSTextStyles(
                  //       fontWeight: _fw,
                  //       fontSize: _fs.sfsbpr,
                  //       color: Colors.black,
                  //     ),
                  //   ),
                  //   const SizedBox(width: double.infinity, height: 16),
                  //   DSText(
                  //     text:
                  //         '自定义字体缩放(FS:${_fs.scfs} = pt + (screenPixelRatio - pixelRatio) * 2',
                  //     styles: DSTextStyles(
                  //       fontWeight: _fw,
                  //       fontSize: _fs.scfs,
                  //       color: Colors.black,
                  //     ),
                  //   ),

                  DSText(
                    data: 'largeTitle 文本',
                    type: DSTextType.largeTitle,
                  ),
                  DSText(
                    data: 'title1 文本',
                    type: DSTextType.title1,
                  ),
                  DSText(
                    data: 'title2 文本',
                    type: DSTextType.title2,
                  ),
                  DSText(
                    data: 'title3 文本',
                    type: DSTextType.title3,
                  ),
                  DSText(
                    data: 'title4 文本',
                    type: DSTextType.title4,
                  ),
                  DSText(
                    data: 'title5 文本',
                    type: DSTextType.title5,
                  ),
                  DSText(
                    data: 'headline 文本',
                    type: DSTextType.headline,
                  ),
                  DSText(
                    data: 'body 文本',
                    type: DSTextType.body,
                  ),
                  DSText(
                    data: 'callout 文本',
                    type: DSTextType.callout,
                  ),
                  DSText(
                    data: 'callout 文本',
                    type: DSTextType.callout,
                  ),
                  DSText(
                    data: 'subheadline 文本',
                    type: DSTextType.subheadline,
                  ),
                  DSText(
                    data: 'footnote 文本',
                    type: DSTextType.footnote,
                  ),
                  DSText(
                    data: 'caption1 文本',
                    type: DSTextType.caption1,
                  ),
                  DSText(
                    data: 'caption2 文本',
                    type: DSTextType.caption2,
                  ),

                  DSText(
                      data: 'TextTextTextTextTextTextTextTextTextTextTextText'),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }

  ///
  List<Widget> renderWidgets() {
    final List<Typography> list = [
      Typography(
        text: "WCTextStyleHeadline Medium 22 BW_0_alpha_0.9 公众号文章标题、大页面标题",
        fw: FontWeight.w500,
        fs: 22,
        fc: Colors.black.withOpacity(0.9),
      ),
      Typography(
        text: "WCTextEmTitle Medium 17 BW_0_alpha_0.9 弹窗标题",
        fw: FontWeight.w500,
        fs: 17,
        fc: Colors.black.withOpacity(0.9),
      ),
      Typography(
        text: "WCTextStyleTitle Regular 17 BW_0_alpha_0.9 列表内标题、聊天气泡消息",
        fw: FontWeight.w400,
        fs: 17,
        fc: Colors.black.withOpacity(0.9),
      ),
      Typography(
        text: "WCTextStyleEmGroupTitle Medium 15 BW_0_alpha_0.9 看一看分组标题",
        fw: FontWeight.w500,
        fs: 15,
        fc: Colors.black.withOpacity(0.9),
      ),
      Typography(
        text: "WCTextStyleGroupTitle Regular 14 BW_0_alpha_0.5 tableview分组标题",
        fw: FontWeight.w500,
        fs: 14,
        fc: Colors.black.withOpacity(0.5),
      ),
      Typography(
        text: "WCTextStyleBody Regular 17 BW_0_alpha_0.5 表单预设内容、弹窗正文",
        fw: FontWeight.w400,
        fs: 17,
        fc: Colors.black.withOpacity(0.5),
      ),
      Typography(
        text: "WCTextStyleText Regular 17 BW_0_alpha_0.9 公众号、大标题页面正文",
        fw: FontWeight.w400,
        fs: 17,
        fc: Colors.black.withOpacity(0.9),
      ),
      Typography(
        text: "WCTextStyleEmDesc Regular 14 BW_0_alpha_0.5 profile页描述",
        fw: FontWeight.w400,
        fs: 14,
        fc: Colors.black.withOpacity(0.5),
      ),
      Typography(
        text: "WCTextStyleDesc Regular 14 BW_0_alpha_0.3 tableview二级描述",
        fw: FontWeight.w400,
        fs: 14,
        fc: Colors.black.withOpacity(0.3),
      ),
      Typography(
        text: "WCTextStyleFootnote Regular 12 BW_0_alpha_0.3 tableview时间标注",
        fw: FontWeight.w400,
        fs: 12,
        fc: Colors.black.withOpacity(0.3),
      ),
    ];
    final List<Widget> widgets = [];
    for (final item in list) {
      widgets.add(
        DSText(data: item.text),
      );
      widgets.add(const SizedBox(width: double.infinity, height: 16));
    }
    return widgets;
  }
}

///
class Typography {
  ///
  Typography({
    required this.text,
    required this.fw,
    required this.fs,
    required this.fc,
  });

  ///
  final String text;

  ///
  final FontWeight fw;

  ///
  final double fs;

  ///
  final Color fc;
}
