import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetIconExample,
)
class IconExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const size = 120.0;
    const iconSize = 36.0;
    final crossAxisCount = (MediaQuery.of(context).size.width ~/ size).floor();
    final icons = wbIconsMap.keys.toList();
    return Scaffold(
      appBar: const DSNavBar(titleText: 'Icon 图标'),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
        ),
        itemCount: icons.length,
        itemBuilder: (BuildContext context, int index) {
          final _iconKey = icons[index];
          final _icon = wbIconsMap[_iconKey];
          return Container(
            width: size,
            height: size,
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: iconSize,
                  height: iconSize,
                  child: Icon(
                    _icon,
                    color: Colors.blue,
                    size: iconSize,
                  ),
                ),
                Text(_iconKey),
              ],
            ),
          );
        },
      ),
    );
  }
}
