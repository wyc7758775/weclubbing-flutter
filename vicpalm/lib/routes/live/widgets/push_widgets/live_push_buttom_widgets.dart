import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/grid/grid.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

///
class LivePushButtomWidgets extends StatelessWidget {
  ///
  const LivePushButtomWidgets({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.yellow,
      height: 80,
      child: _buildGrid(),
    );
  }

  Widget _buildDSGrid() {
    final List<Map<String, String>> _controlsArr = [
      {'text': '预播管理', 'image': 'assets/images/home/zc_recommended.png'},
      {'text': '商品', 'image': 'assets/images/home/zc_recommended.png'},
      {'text': '', 'image': 'assets/images/home/zc_recommended.png'},
      {'text': '聊天室', 'image': 'assets/images/home/zc_recommended.png'},
      {'text': '资料库', 'image': 'assets/images/home/zc_recommended.png'}
    ];
    final _slivers = <Widget>[];
    for (var i = 0; i < _controlsArr.length; i++) {
      if (i == 2) {
        _slivers.add(
          DSGridItem(
            iconWidget: DSImage.asset(
              'assets/images/home/zc_recommended.png',
              width: 50,
              height: 50,
            ),
            textStyle: const TextStyle(color: Colors.black, fontSize: 12),
            onPress: () {
              // Get.toNamed<dynamic>(IMPageKeys.imDeleteMember); iMChatSelectedMerchants imAddMember
            },
          ),
        );
      } else {
        _slivers.add(
          DSGridItem(
            iconWidget: DSImage.asset(
              'assets/images/home/zc_recommended.png',
              width: 31,
              height: 28,
            ),
            text: _controlsArr[i]['text']!,
            textStyle: const TextStyle(color: Colors.black, fontSize: 12),
            onPress: () {
              // Get.toNamed<dynamic>(IMPageKeys.imDeleteMember); iMChatSelectedMerchants imAddMember
            },
          ),
        );
      }
    }
    return DSGrid(
      columnNum: 5,
      children: [
        ..._slivers,
      ],
    );
  }

  /// 群成员宫格
  Widget _buildGrid() {
    return Container(
      // height: _gridHeight,
      // padding: const EdgeInsets.symmetric(horizontal: 0),
      // margin: const EdgeInsets.only(bottom: 10),
      child: Container(
        // decoration: BoxDecoration(borderRadius: BorderRadius.circular(0)),
        // clipBehavior: Clip.hardEdge,
        child: DSGridTheme.merge(
          data: const DSGridThemeData(itemHeight: 80),
          child: _buildDSGrid(),
        ),
      ),
    );
  }
}
