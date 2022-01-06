import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 分享
enum ShareItemTypes {
  /// 海报
  post,

  /// 微信
  wechat,

  /// 朋友圈
  moments,

  /// 链接
  link,

  /// 企业群
  team,

  /// 短信
  msg,

  /// 名片商城
  cardShop,

  /// 一键邀请
  invite,
}

///
class ShareItem {
  ///
  static void show({
    List<ShareItemTypes>? types,
    Function(int index, ShareItemTypes type)? onTapCallBack,
  }) {
    types ??= [
      ShareItemTypes.post,
      ShareItemTypes.wechat,
      ShareItemTypes.moments,
      ShareItemTypes.link,
      ShareItemTypes.team,
    ];

    final BuildContext context = Get.context!;
    showModalBottomSheet<Widget>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      builder: (BuildContext context) {
        return ShareItemFirst(
          types: types,
          onTapCallBack: onTapCallBack,
        );
      },
    );
  }
}

/// create by 韦斌 on 2022/1/5 19:27
/// 说明: 第一种分享类型
class ShareItemFirst extends StatelessWidget {
  ///
  ShareItemFirst({
    this.types,
    this.onTapCallBack,
    Key? key,
  }) : super(key: key);

  ///
  List<ShareItemTypes>? types;

  ///
  Function(int index, ShareItemTypes type)? onTapCallBack;

  /// 分享对应数据
  final shareData = {
    ShareItemTypes.cardShop: {
      "title": "名片商城",
      "icon": "assets/images/share/storeIcon@3x.png"
    },
    ShareItemTypes.post: {
      "title": "海报",
      "icon": "assets/images/share/sharePoster@3x.png"
    },
    ShareItemTypes.wechat: {
      "title": "微信",
      "icon": "assets/images/share/wfriend@3x.png"
    },
    ShareItemTypes.moments: {
      "title": "朋友圈",
      "icon": "assets/images/share/pengyouquan@3x.png"
    },
    ShareItemTypes.link: {
      "title": "链接",
      "icon": "assets/images/share/share_link@3x.png"
    },
    ShareItemTypes.team: {
      "title": "企业群",
      "icon": "assets/images/share/share_chat@3x.png"
    },
    ShareItemTypes.msg: {
      "title": "短信",
      "icon": "assets/images/share/share_chat@3x.png"
    },
    ShareItemTypes.invite: {
      "title": "一键邀请",
      "icon": "assets/images/share/wfriend@3x.png"
    },
  };

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 48,
              color: Colors.transparent,
              alignment: Alignment.center,
              child: const Text("分享到"),
            ),
            GridView.custom(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
              ),
              childrenDelegate: SliverChildBuilderDelegate(
                (
                  context,
                  index,
                ) {
                  return GestureDetector(
                    onTap: () {
                      if (onTapCallBack != null) {
                        onTapCallBack!(index, types![index]);
                      }
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          shareData[types![index]]!["icon"].toString(),
                          width: 30,
                          height: 30,
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Text(
                          shareData[types![index]]!["title"].toString(),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(),
                        ),
                      ],
                    ),
                  );
                },
                childCount: types!.length,
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: 48,
                color: Colors.transparent,
                alignment: Alignment.center,
                child: const Text("取消"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
