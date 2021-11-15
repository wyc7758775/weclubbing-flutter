import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/grid/grid.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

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
      child: _buildGrid(),
    );
  }

  Widget _buildDSGrid() {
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
    final _slivers = <Widget>[];
    for (var i = 0; i < _controlsArr.length; i++) {
      _slivers.add(
        DSGridItem(
          iconWidget: DSImage.asset(
            _controlsArr[i]['image'] ?? '',
            width: 32,
            height: 32,
          ),
          text: _controlsArr[i]['text'] ?? '',
          textStyle: const TextStyle(color: Colors.black, fontSize: 12),
          onPress: () => _onPress(_controlsArr[i]),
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

  ///
  Widget _buildGrid() {
    return Container(
      child: Container(
        child: DSGridTheme.merge(
          data: const DSGridThemeData(itemHeight: 80),
          child: _buildDSGrid(),
        ),
      ),
    );
  }

  void _onPress(Map<String, String> item) {
    switch (item['text']) {
      case '预播管理':
        Navigator.pop(context);
        break;
      case '美颜':
        break;
      case '横竖屏':
        break;
      case '权限管理':
        break;
      case '账户':
        break;
      case '清晰度':
        break;
      case '推流链接':
        break;
      case '设置':
        break;
    }
  }
}
