import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///  头部
class LivePlayHead extends StatelessWidget {
  ///  构造
  const LivePlayHead(
      {Key? key,
      required this.headUrl,
      required this.title,
      required this.count,
      this.refresh,
      this.detail,
      this.collect,
      required this.isCollect,
      required this.isPrivate,
      required this.replay,
      required this.isFullScreen})
      : super(key: key);

  ///  头像
  final String headUrl;

  ///  标题
  final String title;

  ///  观看人数
  final String count;

  ///  是否收藏
  final bool isCollect;

  ///  私密
  final bool isPrivate;

  ///  回放
  final bool replay;

  ///  回放
  final bool isFullScreen;

  ///  详情回调
  final VoidCallback? detail;

  ///  收藏回调
  final VoidCallback? collect;

  ///  刷新回调
  final VoidCallback? refresh;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              height: 40,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.0),
                  color: Colors.black.withOpacity(0.5)),
              padding: const EdgeInsets.fromLTRB(4, 4, 8, 4),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: DSImage.network(
                      headUrl,
                      width: 32,
                      height: 32,
                      fit: BoxFit.fill,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.only(left: 8, right: 24),
                    width: 140,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: context.t14.color_white(context).fw600,
                        ),
                        Text(
                          "$count观看",
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: context.t11.color_white(context),
                        ),
                      ],
                    ),
                  ),
                  DSTouchable(
                      onPress: collect,
                      child: Container(
                        width: 48,
                        height: 24,
                        padding: const EdgeInsets.only(top: 4, bottom: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.0),
                          color: DSColors.main_color_blue,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          isCollect ? "收藏" : "店铺",
                          style: context.t12.color_white(context),
                        ),
                      )),
                ],
              ),
            ),
            Expanded(child: Container()),
            DSTouchable(
              onPress: refresh,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.black.withOpacity(0.5)),
                padding: const EdgeInsets.all(6),
                margin: EdgeInsets.only(right: isFullScreen ? 50 : 0),
                child: DSImage.asset(
                  "assets/images/im/iconReflash@3x.png",
                  width: 20,
                  height: 20,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 40,
          width: 100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              if (replay)
                Container(
                  height: 18,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: DSColors.color_FF6300,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Text(
                    '回放中',
                    style: context.t11.color_white(context),
                  ),
                ),
              if (isPrivate)
                DSImage.asset("assets/images/live/icon_private.png",
                    height: 18, width: 43),
            ],
          ),
        )
      ],
    );
  }
}
