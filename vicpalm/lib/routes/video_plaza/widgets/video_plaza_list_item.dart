import 'package:com_weclubbing_vicpalm/routes/home/models/get_video_plaza_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/widgets/video_plaza_list_item_controls.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

///
class VideoPlazaListItem extends StatelessWidget {
  ///
  const VideoPlazaListItem({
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

  @override
  Widget build(BuildContext context) {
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
          Positioned(
            width: _w,
            top: 50,
            left: 5,
            child: Row(
              children: [
                Container(
                  height: 50,
                  width: 200,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25)),
                    color: Color.fromARGB(250, 19, 28, 67),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        child: Image.network(
                          item.merchantHeadImg.toString(),
                          width: 45,
                          height: 45,
                          // fit: BoxFit.fitHeight,
                        ),
                      ),
                      // Container(
                      //   margin: EdgeInsets.only(left: 5),
                      //   height: 45,
                      //   width: 45,
                      //   decoration: const BoxDecoration(
                      //     borderRadius: BorderRadius.all(Radius.circular(30)),
                      //     //color: Colors.blue,
                      //   ),
                      //   child: Image.network(
                      //     item.merchantHeadImg.toString(),
                      //     // fit: BoxFit.fitHeight,
                      //   ),
                      // ),
                      Expanded(
                          child: Container(
                        margin: EdgeInsets.fromLTRB(3, 0, 0, 0),
                        height: 20,
                        child: Text(
                          "${item.merchantName}",
                          style: TextStyle(
                              color: Colors.white,
                              overflow: TextOverflow.ellipsis),
                        ),
                      )),
                      TextButton(
                        onPressed: () {},
                        child: Container(
                          margin: EdgeInsets.only(right: 5),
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
                          child: Center(
                            child: Text(
                              "关注",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                // fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 45,
                  width: 45,
                  margin: EdgeInsets.only(left: 50),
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
                    child: Icon(
                      Icons.corporate_fare,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  ),
                ),
                Container(
                  height: 45,
                  width: 45,
                  margin: EdgeInsets.only(left: 20),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                    //color: Colors.deepOrangeAccent,
                  ),
                  child: TextButton(
                    onPressed: () {
                      Get.back<dynamic>();
                    },
                    child: Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 50,
            left: 10,
            child: Container(
              margin: const EdgeInsets.only(top: 10),
              height: 80,
              width: 260,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  color: Colors.white),
              child: Row(
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 5),
                    height: 75,
                    width: 75,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      color: Colors.black,
                    ),
                    child: Image.network(item.coverImg.toString()),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 5),
                    width: 145,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      // color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Row(
                            children: [
                              Container(
                                height: 22,
                                width: 140,
                                child: Text(
                                  "${item.description}",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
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
                                style: TextStyle(
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Container(
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: Text(
                                      "到店商品",
                                      style: TextStyle(color: Colors.blue),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Container(
                    //color: Colors.white,
                    margin: EdgeInsets.only(top: 50),
                    child: Icon(
                      Icons.shopping_cart,
                      color: Colors.blue,
                    ),
                  )
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 10,
            child: Text(
              "${item.title}",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
