import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

///
class LivePushRightWidgets extends StatelessWidget {
  ///
  const LivePushRightWidgets({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: Align(
        alignment: Alignment.bottomRight,
        child: _buildContext(),
      ),
    );
  }

  /// 群成员宫格
  Widget _buildContext() {
    final List<Map<String, String>> _controlsArr = [
      {'text': '刷新弹幕', 'image': 'assets/images/home/zc_recommended.png'},
      {'text': '前后镜头', 'image': 'assets/images/home/zc_recommended.png'},
      {'text': '分享', 'image': 'assets/images/home/zc_recommended.png'},
      {'text': '更多', 'image': 'assets/images/home/zc_recommended.png'}
    ];
    final _slivers = <Widget>[];
    for (var i = 0; i < _controlsArr.length; i++) {
      _slivers
          .add(DSTouchable(onPress: () {}, child: _buildItem(_controlsArr[i])));
    }
    return Container(
      height: 320,
      color: Colors.greenAccent,
      child: Column(children: [
        ..._slivers,
      ]),
    );
  }

  Widget _buildItem(Map<String, String> item) {
    print(item['text']);
    return SizedBox(
      height: 80,
      // color: DSColors.blue,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          DSImage.asset(
            'assets/images/home/zc_recommended.png',
            width: 50,
            height: 50,
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            item['text']!,
            style: const TextStyle(color: Colors.black),
          )
        ],
      ),
    );
  }
}
