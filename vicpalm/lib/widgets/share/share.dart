import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 分享
enum ShareTypes {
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
}

/// 分享对话框
class Share {
  static void show({
    List<ShareTypes>? types,
  }) {
    types ??= [
      ShareTypes.post,
      ShareTypes.wechat,
      ShareTypes.moments,
      ShareTypes.link,
      ShareTypes.team
    ];
    // Get.bottomSheet<dynamic>(ShareDialog(
    //   types: types,
    // ));
  }

  static void shareGoods({required String goodsCode}) {}

  static void shareMerchant({required String merchantCode}) {}

  /// 分享直播间
  static void shareLive({required String liveCode}) {}

  /// 分享图片
  static void shareImage() {}
}

///
class ShareDialog extends StatelessWidget {
  ///
  const ShareDialog(
      {Key? key, required this.action, required this.types, required this.code})
      : super(key: key);

  /// 分享类型对话框
  final List<ShareTypes> types;

  /// 分享内容 0,商品，1，企业，2直播间
  final int action;

  /// 内容ID
  final String code;

  @override
  Widget build(BuildContext context) {
    const shareData = {
      ShareTypes.post: {
        "title": "海报",
        "icon": "assets/images/share/sharePoster@3x.png"
      },
      ShareTypes.wechat: {
        "title": "微信",
        "icon": "assets/images/share/wfriend@3x.png"
      },
      ShareTypes.moments: {
        "title": "朋友圈",
        "icon": "assets/images/share/pengyouquan@3x.png"
      },
      ShareTypes.link: {
        "title": "链接",
        "icon": "assets/images/share/share_link@3x.png"
      },
      ShareTypes.team: {
        "title": "企业群",
        "icon": "assets/images/share/share_chat@3x.png"
      },
    };

    List<Widget> item = [];
    final count = types.length > 4 ? 4 : types.length;
    final cellWidth = (MediaQuery.of(context).size.width - 24) / count;
    for (int i = 0; i < types.length; i++) {
      item.add(DSTouchable(
        onPress: () {
          click(i);
        },
        child: Container(
          width: cellWidth,
          alignment: Alignment.center,
          child: Column(
            children: [
              Image.asset(
                shareData[types[i]]!["icon"].toString(),
                width: 30,
              ),
              const SizedBox(height: 8),
              Text(
                shareData[types[i]]!["title"].toString(),
                style: TextStyle(color: DSColors.black3, fontSize: 12),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ));
    }
    return DSTouchable(
      onPress: () {
        Navigator.pop(context);
      },
      child: Container(
        color: DSColors.black.withOpacity(0.15),
        alignment: Alignment.bottomCenter,
        child: DSTouchable(
          onPress: () {},
          child: Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12), color: DSColors.white),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8),
                Text(
                  "分享商品",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
                const SizedBox(height: 24),
                Wrap(
                  children: item,
                ),
                Container(
                  height: 12,
                  color: DSColors.borderColor,
                ),
                DSTouchable(
                    child: Container(
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(12),
                          bottomLeft: Radius.circular(12))),
                  height: 45,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "取消",
                        style: TextStyle(color: DSColors.black6, fontSize: 14),
                      ),
                    ],
                  ),
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }

  ///
  void click(int index) {
    // if(index)
  }
}
