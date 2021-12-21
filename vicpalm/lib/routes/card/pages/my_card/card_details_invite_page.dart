import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/12/20 14:56
/// 说明: 名片详情邀请海报
class CardDetailsInvitePage extends StatefulWidget {
  /// 邀请海报
  const CardDetailsInvitePage({
    this.onTap,
    this.child,
    Key? key,
  }) : super(key: key);

  /// 点击事件回调
  final Function()? onTap;

  ///
  final Widget? child;

  @override
  _CardDetailsInvitePageState createState() => _CardDetailsInvitePageState();
}

class _CardDetailsInvitePageState extends State<CardDetailsInvitePage> {
  /// 坐标
  final offsetA = const Offset(15, kToolbarHeight + 100).obs;

  final imgWidth = 44.0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 30), () {
      offsetA(Offset(
        MediaQuery.of(context).size.width - 44 - 15,
        MediaQuery.of(context).size.height * 0.7,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    final icon = Container(
      width: imgWidth,
      height: imgWidth,
      decoration: BoxDecoration(
        color: context.color_primary2,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Column(
        children: [
          Icon(
            Icons.person,
            color: context.color_ffffff,
          ),
          Text(
            "邀请合伙人",
            style: context.t12.copyWith(fontSize: 8).color_ffffff(context),
          ),
        ],
      ),
    );

    return Positioned(
      left: offsetA.value.dx,
      top: offsetA.value.dy,
      child: Draggable(
          childWhenDragging: Container(),
          feedback: Material(
            color: Colors.transparent,
            child: widget.child ?? icon,
          ),
          child: DSTouchable(
            onPress: widget.onTap,
            child: widget.child ?? icon,
          ),
          onDraggableCanceled: (Velocity velocity, Offset offset) {
            double x;
            double y;

            if (offset.dx > MediaQuery.of(context).size.width / 2) {
              x = MediaQuery.of(context).size.width - imgWidth - 15;
            } else {
              x = 15;
            }

            double bottomRes = MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.bottom -
                imgWidth;

            if (offset.dy < MediaQuery.of(context).size.height / 2) {
              if (offset.dy < MediaQuery.of(context).padding.top) {
                y = MediaQuery.of(context).padding.top + imgWidth;
              } else {
                y = offset.dy;
              }
            } else {
              if (offset.dy > bottomRes) {
                y = bottomRes;
              } else {
                y = offset.dy;
              }
            }

            offsetA(Offset(x, y));
          }),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
