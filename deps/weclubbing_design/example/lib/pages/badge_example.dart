import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetBadgeExample,
)
class BadgeExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const DSNavBar(titleText: 'Badge 徽标'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const DSCellGroup(border: false, title: '基础用法'),
            Row(
              children: [
                const SizedBox(width: 20),
                DSBadge(
                  content: '0',
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  content: '10',
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  content: 'Hot',
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  dot: true,
                  child: renderChild(),
                ),
              ],
            ),
            const DSCellGroup(border: false, title: '方向'),
            Row(
              children: [
                const SizedBox(width: 20),
                DSBadge(
                  align: DSBadgeAlign.topLeft,
                  content: '1',
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  content: '1',
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  align: DSBadgeAlign.bottomLeft,
                  content: '1',
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  align: DSBadgeAlign.bottomRight,
                  content: '1',
                  child: renderChild(),
                ),
              ],
            ),
            const DSCellGroup(border: false, title: '自定义方向'),
            Row(
              children: [
                const SizedBox(width: 20),
                DSBadge(
                  alignment: Alignment.topCenter,
                  offset: Offset.zero,
                  content: '1',
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  alignment: Alignment.centerLeft,
                  offset: Offset.zero,
                  content: '1',
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  alignment: Alignment.center,
                  offset: Offset.zero,
                  content: '1',
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  alignment: Alignment.centerRight,
                  offset: Offset.zero,
                  content: '1',
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  alignment: Alignment.bottomCenter,
                  offset: Offset.zero,
                  content: '1',
                  child: renderChild(),
                ),
              ],
            ),
            const DSCellGroup(border: false, title: '最大值'),
            Row(
              children: [
                const SizedBox(width: 20),
                DSBadge(
                  content: '100',
                  max: 9,
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  content: '100',
                  max: 20,
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  content: '100',
                  max: 99,
                  child: renderChild(),
                ),
              ],
            ),
            const DSCellGroup(border: false, title: '自定义颜色'),
            Row(
              children: [
                const SizedBox(width: 20),
                DSBadge(
                  content: '0',
                  color: Colors.blue,
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  content: '100',
                  max: 99,
                  color: Colors.blue,
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  dot: true,
                  color: Colors.blue,
                  child: renderChild(),
                ),
              ],
            ),
            const DSCellGroup(border: false, title: '自定义图标'),
            Row(
              children: [
                const SizedBox(width: 20),
                DSBadge(
                  contentWidget: const DSIcon(
                    icon: Icons.photo,
                    size: 10,
                    color: Colors.white,
                  ),
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  contentWidget: const DSIcon(
                    icon: Icons.photo,
                    size: 10,
                    color: Colors.white,
                  ),
                  child: renderChild(),
                ),
                const SizedBox(width: 20),
                DSBadge(
                  contentWidget: const DSIcon(
                    icon: Icons.photo,
                    size: 10,
                    color: Colors.white,
                  ),
                  child: renderChild(),
                ),
              ],
            ),
            const DSCellGroup(border: false, title: '独立展示'),
            Row(
              children: const [
                SizedBox(width: 20),
                DSBadge(
                  content: '20',
                ),
                SizedBox(width: 20),
                DSBadge(
                  content: '100',
                  max: 99,
                ),
                SizedBox(width: 20),
                DSBadge(
                  dot: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  ///
  Widget renderChild() {
    return Container(
      width: 40,
      height: 40,
      color: Colors.white,
    );
  }
}
