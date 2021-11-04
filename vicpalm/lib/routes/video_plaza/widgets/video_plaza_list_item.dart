import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/pages/video_plaza_list.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/widgets/video_plaza_list_item_controls.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

class VideoPlazaListItem extends StatelessWidget {
  final _VideoPlazaController = Get.put(VideoPlazaController());

  VideoPlazaListItem({
    Key? key,
    required this.aliPlayerListController,
    required this.item,
    required this.index,
    required this.active,
    required this.isFirstRenderShow,
  }) : super(key: key);

  /// 播放器控制器
  final AliPlayerListController aliPlayerListController;

  /// 数据
  final GetVideoPlazaListItem item;

  /// 下标
  final int index;

  /// 是否活动
  final bool active;

  /// 第一帧是否显示
  final bool isFirstRenderShow;

  ///
  final isLike = 0.obs;
  @override
  Widget build(BuildContext context) {
    final _args = Get.arguments as VideoPlazaListPageProps;
    final List images = Commons.getGoodsImg(item.orderEvent!.image ?? "");
    isLike(item.collect);
    final _w = MediaQuery.of(context).size.width;
    final _h = MediaQuery.of(context).size.height;
    return Container(
      width: _w,
      height: _h,
      alignment: Alignment.center,
      child: Stack(
        children: [
          Offstage(
            offstage: active && isFirstRenderShow,
            child: Container(
              width: _w,
              height: _h,
              alignment: Alignment.center,
              child: DSImage.network(
                OssHelper.snapshotVideo(
                  item.url!,
                  t: 0,
                  force: true,
                ),
                width: _w,
                height: _h,
              ),
            ),
          ),
          if (active)
            Container(
              width: _w,
              height: _h,
              alignment: Alignment.center,
              child: VideoPlazaListItemControls(
                playerController: aliPlayerListController,
                index: index,
                active: active,
              ),
            ),
          SafeArea(
            left: false,
            top: true,
            right: false,
            bottom: false,
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 15),
                  height: 50,
                  width: 200,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                      color: Color.fromARGB(150, 39, 34, 43)),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(30)),
                        child: DSImage.network(
                          item.merchantHeadImg.toString(),
                          width: 45,
                          height: 45,
                          // fit: BoxFit.fitHeight,
                        ),
                      ),
                      Expanded(
                          child: Container(
                        margin: const EdgeInsets.fromLTRB(3, 0, 0, 0),
                        height: 20,
                        child: Text(
                          "${item.merchantName}",
                          style: const TextStyle(
                              color: Colors.white,
                              overflow: TextOverflow.ellipsis),
                        ),
                      )),
                      TextButton(
                        onPressed: () {
                          if (item.collect == 0) {
                            if (item.merchantCode != null) {
                              _VideoPlazaController.addCollection(
                                  item.merchantCode!, CollectionType.company);
                              DSToast.show(text: '收藏成功');
                            }
                            isLike(1);
                            item.collect = 1;
                          }
                          DSToast.show(text: '您已收藏');
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 5),
                          height: 25,
                          width: 45,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(24)),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color.fromRGBO(225, 141, 69, 1),
                                Color.fromRGBO(225, 65, 49, 5),
                              ],
                            ),
                          ),
                          child: Obx(() => Center(
                                child: Attention(isLike.value),
                              )),
                        ),
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (!_args.fromEnterprise)
                        Container(
                          height: 45,
                          width: 45,
                          margin: const EdgeInsets.fromLTRB(50, 15, 0, 0),
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(30)),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color.fromRGBO(225, 141, 69, 1),
                                Color.fromRGBO(225, 65, 49, 5),
                              ],
                            ),
                          ),
                          child: TextButton(
                            child: const Icon(
                              Icons.corporate_fare,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              Get.toNamed<dynamic>(
                                  UserPageKeys.enterpriseVideoList,
                                  arguments: item);
                            },
                          ),
                        ),
                      Container(
                        height: 45,
                        width: 45,
                        margin: const EdgeInsets.fromLTRB(20, 10, 0, 0),
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(
                              Radius.circular(30),
                            ),
                            color: Color.fromARGB(150, 39, 34, 43)),
                        child: TextButton(
                          onPressed: () {
                            Get.back<dynamic>();
                          },
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 24,
            child: SafeArea(
              left: true,
              top: true,
              right: true,
              bottom: true,
              child: SizedBox(
                width: _w,
                height: 140,
                child: Column(
                  children: [
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                                parameters: {
                                  "code": item.eventCodes.toString()
                                });
                          },
                          child: Container(
                            //margin: const EdgeInsets.only(top: 10),
                            height: 80,
                            width: 260,
                            decoration: const BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(8)),
                                color: Colors.white),
                            child: Row(
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(left: 5),
                                  height: 75,
                                  width: 75,
                                  decoration: const BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8)),
                                    color: Colors.black,
                                  ),
                                  child: images.isNotEmpty
                                      ? Image.network(images[0].toString())
                                      : null,
                                ),
                                Container(
                                  margin: const EdgeInsets.only(left: 5),
                                  width: 145,
                                  decoration: const BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8)),
                                    // color: Colors.white,
                                  ),
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 8),
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              height: 22,
                                              width: 140,
                                              child: Text(
                                                "${item.title}",
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Row(
                                          children: [
                                            Text(
                                              "￥${item.playVolume}",
                                              style: const TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Row(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Commoditytype(item
                                                    .orderEvent?.typeCode
                                                    .toString()),
                                              ),
                                            ],
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                Container(
                                  //color: Colors.white,
                                  margin: const EdgeInsets.only(top: 50),
                                  child: const Icon(
                                    Icons.shopping_cart,
                                    color: Colors.blue,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Flexible(
                      child: Container(
                        margin: const EdgeInsets.only(left: 15),
                        //color: Colors.red,
                        width: _w,
                        //height: 40,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "${item.description}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                maxLines: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),

          // Positioned(
          //   bottom: 20,
          //   left: 15,
          //   child: SafeArea(
          //     left: true,
          //     top: true,
          //     right: true,
          //     bottom: true,
          //     child: Text(
          //       "${item.title}",
          //       style: const TextStyle(color: Colors.white, fontSize: 16),
          //     ),
          //   ),
          // ),

          // Positioned(
          //   bottom: 20,
          //   left: 10,
          //   child: SafeArea(
          //     bottom: true,
          //     child: Text(
          //       "${item.title}",
          //       style: const TextStyle(color: Colors.white, fontSize: 16),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}

///关注
Widget Attention(int a) {
  if (a == 0) {
    return const Text(
      "关注",
      style: TextStyle(
        color: Colors.white,
        fontSize: 10,
        // fontWeight: FontWeight.w400,
      ),
    );
  } else {
    return const Text(
      "已关注",
      style: TextStyle(
        color: Colors.white,
        fontSize: 10,
        // fontWeight: FontWeight.w400,
      ),
    );
  }
}

/// 商品类型
Widget Commoditytype(String? typeCode) {
  String value = "";
  Color? bgColor;

  if (typeCode == 'virtual') {
    value = '虚拟商品';
    bgColor = const Color.fromRGBO(255, 183, 77, 1);
  } else if (typeCode == 'deposit') {
    value = '定金商品';
    bgColor = const Color.fromRGBO(255, 183, 77, 1);
  } else if (typeCode == 'logistics') {
    value = '物流商品';
    bgColor = const Color.fromRGBO(255, 111, 0, 1);
  } else if (typeCode == 'service') {
    value = '到店商品';
    bgColor = const Color.fromRGBO(46, 109, 255, 1);
  } else if (typeCode == 'estate') {
    value = '定金商品';
    bgColor = const Color.fromRGBO(46, 109, 255, 1);
  }

  return Text(
    value,
    style: TextStyle(color: bgColor),
  );
}
