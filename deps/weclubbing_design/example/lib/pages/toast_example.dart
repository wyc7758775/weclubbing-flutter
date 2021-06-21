import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetToastExample,
)
class ToastExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const DSNavBar(titleText: 'toast 轻提示'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSCellGroup(
              title: '文本提示',
              children: [
                DSCell(
                  title: '上',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSToast.show(text: '文本提示', position: DSToastPosition.top);
                  },
                ),
                DSCell(
                  title: '中',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSToast.show(
                        text: '文本提示', position: DSToastPosition.center);
                  },
                ),
                DSCell(
                  title: '下',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSToast.show(text: '文本提示');
                  },
                ),
              ],
            ),
            DSCellGroup(
              title: '图标提示',
              children: [
                DSCell(
                  title: '加载',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSToast.show(text: '加载中...', type: DSToastType.loading);
                  },
                ),
                DSCell(
                  title: '成功',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSToast.show(text: '已完成', type: DSToastType.success);
                  },
                ),
                DSCell(
                  title: '失败',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSToast.show(text: '加载失败', type: DSToastType.error);
                  },
                ),
                DSCell(
                  title: '警告',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSToast.show(text: '错误', type: DSToastType.warn);
                  },
                ),
                DSCell(
                  title: '网络错误',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSToast.show(text: '网络错误', type: DSToastType.network);
                  },
                ),
              ],
            ),
            DSCellGroup(
              title: '自定义图标',
              children: [
                DSCell(
                  title: '自定义图标',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSToast.show(
                        text: '自定义图标', icon: Icons.sentiment_satisfied_alt);
                  },
                ),
              ],
            ),
            DSCellGroup(
              title: '多文本',
              children: [
                DSCell(
                  title: '文本',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSToast.show(text: '文本提示文本提示文本提示文本提示文本提示');
                  },
                ),
                DSCell(
                  title: '图标',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSToast.show(
                        text: '文本提示文本提示文本提示文本提示文本提示',
                        type: DSToastType.success);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
