import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
    Get.bottomSheet<dynamic>(ShareDialog(
      types: types!,
    ));
  }
}

///
class ShareDialog extends StatelessWidget {
  ///
  const ShareDialog({Key? key, required this.types}) : super(key: key);

  /// 分享类型对话框
  final List<ShareTypes> types;

  @override
  Widget build(BuildContext context) {
    const shareData = {
      ShareTypes.post: {
        "title": "海报",
        "icon": "assets/images/share/sharePoster@3x.png"
      },
      ShareTypes.wechat: {
        "title": "微信",
        "icon": "assets/images/share/share_chat@3x.png"
      },
      ShareTypes.moments: {
        "title": "微信",
        "icon": "assets/images/share/pengyouquan@3x.png"
      },
      ShareTypes.link: {
        "title": "微信",
        "icon": "assets/images/share/share_link@3x.png"
      },
      ShareTypes.team: {
        "title": "微信",
        "icon": "assets/images/share/share_link@3x.png"
      },
    };

    List<Widget> list = [];
    List<Widget> item = [];
    const count = 4;
    for (int i = 0; i < types.length; i++) {
      if (i < 4) {
        item.add(Column(
          children: [],
        ));
      }
    }
    return Container(
      color: DSColors.black.withOpacity(0.15),
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12), color: DSColors.white),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Text(
              "分享商品",
              style: TextStyle(color: DSColors.black3, fontSize: 14),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
