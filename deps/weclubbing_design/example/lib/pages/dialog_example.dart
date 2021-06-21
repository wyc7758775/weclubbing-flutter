import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/overlay/overlay.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetDialogExample,
)
class StepsExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Row();
    return Scaffold(
      appBar: const DSNavBar(titleText: 'Dialog 弹出框'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSCellGroup(
              title: '基础用法',
              children: [
                DSCell(
                  title: '弹框',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSDialog.show(
                      titleText: '弹框标题',
                      messageText: '弹框消息',
                      labelText: '弹框描述',
                    );
                  },
                ),
                DSCell(
                  border: false,
                  title: '弹框(反向动画)',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSDialog.show(
                      titleText: '弹框标题',
                      messageText: '弹框消息',
                      labelText: '弹框描述',
                      contentAnimation: DSOverlayZoomOutInAnimation,
                    );
                  },
                ),
              ],
            ),
            DSCellGroup(
              title: '长文本',
              children: [
                DSCell(
                  border: false,
                  title: '弹框',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSDialog.show(
                      titleText: '弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题',
                      messageText: '弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息弹框消息',
                      labelText: '弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述弹框描述',
                    );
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
