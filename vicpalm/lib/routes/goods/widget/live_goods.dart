import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 直播商品组件
class LiveGoodsView extends StatelessWidget {
  ///
  const LiveGoodsView(
      {Key? key,
      required this.live,
      required this.isPrivate,
      required this.hot,
      required this.liveTitle,
      required this.name,
      this.headImg,
      required this.bg})
      : super(key: key);

  /// 是否直播
  final int live;

  /// 是否私密
  final int isPrivate;

  /// 人气
  final int hot;

  /// 直播间标题
  final String liveTitle;

  /// 头像
  final String? headImg;

  /// 企业名称
  final String name;

  /// 直播间背景
  final String bg;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed<void>(LivePageKeys.livePlay);
      },
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        child: Stack(
          children: [
            Container(
              color: Colors.blue,
              child: Column(
                children: [
                  Expanded(
                    child: bg.isNotEmpty
                        ? DSImage.network(
                            bg,
                            width: 200,
                            fit: BoxFit.cover,
                          )
                        : const SizedBox.shrink(),
                  )
                ],
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.only(left: 6, bottom: 6, top: 8, right: 6),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(20)),
                            color: DSColors.black6),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (live == 1)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 2, horizontal: 5),
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(20)),
                                  color: DSColors.red,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.camera,
                                      size: 10,
                                    ),
                                    DSText(
                                      data: "直播中",
                                      style: TextStyle(
                                          color: DSColors.white, fontSize: 10),
                                    )
                                  ],
                                ),
                              ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 2, horizontal: 5),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.fire_extinguisher,
                                    size: 10,
                                  ),
                                  DSText(
                                    data: hot.toString(),
                                    style: TextStyle(
                                        color: DSColors.white, fontSize: 10),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 2, vertical: 1),
                        decoration: BoxDecoration(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(20)),
                            color: DSColors.color_FFB74D),
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(20)),
                                  border: Border.all(
                                    color: DSColors.white,
                                  )),
                              child: Icon(
                                Icons.shopping_bag,
                                color: DSColors.color_F8CA93,
                                size: 10,
                              ),
                            ),
                            const SizedBox(
                              width: 2,
                            ),
                            DSText(
                              data: "私密",
                              style: TextStyle(
                                  fontSize: 10, color: DSColors.white),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Expanded(child: Container()),
                  Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                            child: DSText(
                          data: liveTitle,
                          style: TextStyle(fontSize: 12, color: DSColors.white),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        )),
                        const Icon(Icons.whatshot),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                          border: Border.all(color: DSColors.white),
                        ),
                        child: ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(8)),
                          child: headImg != null && headImg!.isNotEmpty
                              ? DSImage.network(
                                  headImg!,
                                  fit: BoxFit.cover,
                                )
                              : const SizedBox.shrink(),
                        ),
                      ),
                      const SizedBox(
                        width: 3,
                      ),
                      Expanded(
                          child: DSText(
                        data: name,
                        style: TextStyle(fontSize: 12, color: DSColors.white),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      )),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
