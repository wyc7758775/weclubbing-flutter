import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

/// 图标实例页面
@GetXRouteGetPage(name: HomePageKeys.homeIcons)
class HomeTabIconsPage extends StatefulWidget {
  /// 构造
  const HomeTabIconsPage({Key? key}) : super(key: key);

  @override
  _HomeTabIconsPageState createState() => _HomeTabIconsPageState();
}

class _HomeTabIconsPageState extends State<HomeTabIconsPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final _safe = MediaQuery.of(context).padding.bottom;
    const size = 120.0;
    const iconSize = 36.0;
    final crossAxisCount = (MediaQuery.of(context).size.width ~/ size).floor();
    final icons = wbIconsMap.keys.toList();
    return Scaffold(
      appBar: const DSNavBar(showLeading: false, titleText: '图标集'),
      body: GridView.builder(
        padding: EdgeInsets.only(bottom: _safe + 88),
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
