import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/notice_bar/notice_bar.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design_example/constants/page_keys.dart';

@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetNoticeBarExample)
class NoticeBarExample extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("NoticeBar 通知栏"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 45,
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: const[
                  DSText(
                    data: "基础用法",
                  ),
                ],
              ),
            ),
            DSNoticeBar(
              leadingIcon: Icons.mark_as_unread,
              scrollable: false,
              text: ["在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。"],
            ),
            Container(
              height: 45,
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: const[
                  DSText(
                    data: "滚动播放",
                  ),
                ],
              ),
            ),
            DSNoticeBar(
              text: ["在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。","11111111111111111111111111111111111"],
            ),
          ],
        ),
      ),
    );
  }
}
