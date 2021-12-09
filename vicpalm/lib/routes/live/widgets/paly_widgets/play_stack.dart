import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

///  C端直播遮罩层
class PlayStack extends StatefulWidget {
  ///  构造
  PlayStack({Key? key, required this.hide}) : super(key: key);

  ///  隐藏
  bool hide;

  @override
  _PlayStackState createState() => _PlayStackState();
}

class _PlayStackState extends State<PlayStack> {
  @override
  Widget build(BuildContext context) {
    return widget.hide
        ? Stack(
            children: [
              Positioned(
                bottom: 30,
                right: 12,
                child: DSTouchable(
                  onPress: () {
                    setState(() {
                      widget.hide = false;
                    });
                  },
                  child: Container(
                    width: 32,
                    height: 32,
                    padding: const EdgeInsets.fromLTRB(6, 6, 4, 4),
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: DSColors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child:
                        DSImage.asset("assets/images/im/icon_danmaku_on.png"),
                  ),
                ),
              ),
            ],
          )
        : Stack(
            children: [
              // gestrue
              //头部
              // Positioned(
              //   top: 12 + MediaQuery.of(context).padding.top,
              //   left: 12,
              //   right: 12,
              //   child: head(),
              // ),
              // //  底部
              // Positioned(bottom: 0, left: 0, right: 0, child: bottom()),
            ],
          );
  }
}
