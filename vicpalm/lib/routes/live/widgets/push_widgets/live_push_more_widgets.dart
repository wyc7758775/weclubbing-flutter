import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/grid/grid.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

final List<Map<String, String>> _controlsArr = [
  {'text': '预播管理', 'image': 'assets/images/live/live_more_audio.png'},
  {'text': '美颜', 'image': 'assets/images/live/live_more_beauty.png'},
  {'text': '横竖屏', 'image': 'assets/images/live/live_more_turn.png'},
  {'text': '权限管理', 'image': 'assets/images/live/live_more_client.png'},
  {'text': '账户', 'image': 'assets/images/live/live_more_wallet.png'},
  {'text': '清晰度', 'image': 'assets/images/live/live_more_hd.png'},
  {'text': '推流链接', 'image': 'assets/images/live/live_more_copy.png'},
  {'text': '设置', 'image': 'assets/images/live/live_more_install.png'},
];

///
class LivePushMoreWidgets extends StatefulWidget {
  ///
  const LivePushMoreWidgets({
    Key? key,
  }) : super(key: key);

  @override
  State<LivePushMoreWidgets> createState() => _LivePushMoreWidgetsState();
}

class _LivePushMoreWidgetsState extends State<LivePushMoreWidgets> {
  ///
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      color: context.color_white,
      child: DSGridTheme.merge(
        data: const DSGridThemeData(itemHeight: 80),
        child: _buildGrid(),
      ),
    );
  }

  Widget _buildGrid() {
    final _slivers = <Widget>[];
    for (var i = 0; i < _controlsArr.length; i++) {
      _slivers.add(
        DSGridItem(
          iconWidget: DSImage.asset(
            _controlsArr[i]['image']!,
            width: 32,
            height: 32,
          ),
          text: _controlsArr[i]['text']!,
          textStyle: context.t12,
          onPress: () => _onPress(i),
        ),
      );
    }
    return DSGrid(
      columnNum: 5,
      children: [
        ..._slivers,
      ],
    );
  }

  void _onPress(int index) {
    switch (index) {
      // 预播管理
      case 0:
        Navigator.pop(context);
        break;
      // 美颜
      case 1:
        break;
      // 横竖屏
      case 2:
        break;
      // 权限管理
      case 3:
        break;
      // 账户
      case 4:
        break;
      // 清晰度
      case 5:
        break;
      // 推流链接
      case 6:
        break;
      // 设置
      case 7:
        break;
    }
  }
}
