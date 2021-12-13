import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/image/image.dart';

///  观看直播没有网络
class LiveNotNetWork extends StatelessWidget {
  ///  构造
  const LiveNotNetWork({Key? key, this.cancel, this.refresh}) : super(key: key);

  /// 取消
  final VoidCallback? cancel;

  /// 刷新
  final VoidCallback? refresh;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DSColors.color_27292B,
      body: Column(
        children: [
          Expanded(child: Container()),
          DSImage.asset(
            "assets/images/live/not_network.png",
            height: 135,
            width: 201,
          ),
          Container(
            margin: const EdgeInsets.only(top: 28),
            child: Text(
              "网络飞到外太空了",
              style: TextStyle(color: DSColors.white, fontSize: 15.0),
            ),
          ),
          Expanded(child: Container()),
          Container(
            margin: const EdgeInsets.only(bottom: 52),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DSTouchable(
                  onPress: refresh,
                  child: Container(
                    width: 40,
                    height: 40,
                    margin: const EdgeInsets.only(right: 70),
                    decoration: BoxDecoration(
                        color: DSColors.black,
                        borderRadius: BorderRadius.circular(20)),
                    child: Icon(Icons.refresh, color: DSColors.white, size: 30),
                  ),
                ),
                DSTouchable(
                  onPress: cancel,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        color: DSColors.black,
                        borderRadius: BorderRadius.circular(20)),
                    child: Icon(Icons.cancel_outlined,
                        color: DSColors.white, size: 30),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
