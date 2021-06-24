import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_design_example/constants/page_keys.dart';

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetTagExample)
class TagExample extends StatefulWidget {
  @override
  _TagExampleState createState() => _TagExampleState();
}

///
class _TagExampleState extends State<TagExample> {
  bool temp = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: DSText(
          data: "tag 标签",
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            direction: Axis.vertical,
            spacing: 20,
            children: [
              DSTagTheme(
                data: DSTagThemeData(color: Color(0xffF8F8F8)),
                child: DSTag(
                  title: "基础样式",
                  isFold: false,
                ),
              ),
              DSTagTheme(
                data: DSTagThemeData(
                    color: Color(0xffE0EFFF),
                    titleStyle: TextStyle(color: Color(0xff2E6DFF))),
                child: DSTag(
                  title: "目标选中",
                  isFold: false,
                ),
              ),
              DSTagTheme(
                data: DSTagThemeData(),
                child: DSTag(
                  disable: false,
                  title: "不可点击",
                ),
              ),
              DSTagTheme(
                data: DSTagThemeData(
                    borderWidth: 1, borderColor: Color(0xffABB1B8)),
                child: DSTag(
                  title: "基础样式",
                ),
              ),
              DSTagTheme(
                data: DSTagThemeData(
                    borderWidth: 1,
                    borderColor: Color(0xff2E6DFF),
                    titleStyle: TextStyle(color: Color(0xff2E6DFF))),
                child: DSTag(
                  title: "目标选中",
                ),
              ),
              DSTagTheme(
                data: DSTagThemeData(
                    borderWidth: 1,
                    borderColor: Color(0xff2E6DFF),
                    titleStyle: TextStyle(color: Color(0xff2E6DFF))),
                child: DSTag(
                  disable: false,
                  title: "不可点击",
                ),
              ),
              DSTagTheme(
                data: DSTagThemeData(
                    borderWidth: 1, borderColor: Color(0xffABB1B8)),
                child: DSTag(
                  showDel: true,
                  title: "可操作tag",
                ),
              ),
              DSTagTheme(
                data: DSTagThemeData(
                    borderWidth: 1, borderColor: Color(0xffABB1B8)),
                child: DSTag(
                  showDel: true,
                  title: "超出了7个字的tag",
                ),
              ),
            ],
          )
        ],
      )),
    );
  }
}
