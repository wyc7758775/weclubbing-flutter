import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetActionSheetExample,
)
class ActionSheetExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const _actions = <DSActionSheetItem>[
      DSActionSheetItem(name: '选项一'),
      DSActionSheetItem(name: '选项二'),
      DSActionSheetItem(name: '选项三'),
    ];
    const _overflowActions = <DSActionSheetItem>[
      DSActionSheetItem(name: '选项一'),
      DSActionSheetItem(name: '选项二'),
      DSActionSheetItem(name: '选项三'),
      DSActionSheetItem(name: '选项四'),
      DSActionSheetItem(name: '选项五'),
      DSActionSheetItem(name: '选项六'),
      DSActionSheetItem(name: '选项七'),
      DSActionSheetItem(name: '选项八'),
      DSActionSheetItem(name: '选项九'),
      DSActionSheetItem(name: '选项十'),
    ];
    return Scaffold(
      appBar: const DSNavBar(titleText: 'ActionSheet 动作面板'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSCellGroup(
              title: '基础用法',
              children: [
                DSCell(
                  title: '基础用法',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSActionSheet.show(
                      actions: _actions,
                      titleText: '提示文本、解释文本、警示文本',
                    );
                  },
                ),
                DSCell(
                  border: false,
                  title: '展示取消按钮',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSActionSheet.show(
                      actions: _actions,
                      titleText: '提示文本、解释文本、警示文本',
                      cancelText: '取消',
                    );
                  },
                ),
              ],
            ),
            DSCellGroup(
              title: '宽度撑满',
              children: [
                DSCell(
                  border: false,
                  title: '宽度撑满',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSActionSheet.show(
                      actions: _actions,
                      titleText: '提示文本、解释文本、警示文本',
                      cancelText: '取消',
                      fullWidth: true,
                    );
                  },
                ),
              ],
            ),
            DSCellGroup(
              title: '选项滚动',
              children: [
                DSCell(
                  border: false,
                  title: '选项滚动',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    DSActionSheet.show(
                      actions: _overflowActions,
                      titleText: '提示文本、解释文本、警示文本',
                      cancelText: '取消',
                    );
                  },
                ),
              ],
            ),
            DSCellGroup(
              title: '自定义面板',
              children: [
                DSCell(
                  title: '自定义面板',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    late DSOverlayFutureFunc cancel;
                    cancel = DSActionSheet.show(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const DSText(data: '自定义面板'),
                          DSGrid(
                            scrollable: true,
                            scrollableLineNum: 10,
                            children: List<DSGridItem>.filled(
                              20,
                              DSGridItem(
                                text: "文字",
                                icon: DSIcons.photoO,
                                onPress: () {
                                  cancel();
                                },
                                onLongPress: () {
                                  cancel();
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      titleText: '提示文本、解释文本、警示文本',
                      cancelText: '取消',
                    );
                  },
                ),
                DSCell(
                  border: false,
                  title: '分享面板',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    late DSOverlayFutureFunc cancel;
                    cancel = DSActionSheet.show(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DSGrid(
                            scrollable: true,
                            showScrollBar: false,
                            scrollableLineNum: 10,
                            children: List<DSGridItem>.filled(
                              10,
                              DSGridItem(
                                text: "文字",
                                icon: DSIcons.photoO,
                                onPress: () {
                                  cancel();
                                },
                                onLongPress: () {
                                  cancel();
                                },
                              ),
                            ),
                          ),
                          const DSDivider(),
                          DSGrid(
                            scrollable: true,
                            showScrollBar: false,
                            scrollableLineNum: 10,
                            children: List<DSGridItem>.filled(
                              10,
                              DSGridItem(
                                text: "文字",
                                icon: DSIcons.photoO,
                                onPress: () {},
                                onLongPress: () {},
                              ),
                            ),
                          ),
                        ],
                      ),
                      titleText: '提示文本、解释文本、警示文本',
                      cancelText: '取消',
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
