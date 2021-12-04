import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/alert_dialogs.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 直播商品组件
class LiveGoodsView extends StatelessWidget {
  ///
  const LiveGoodsView({
    Key? key,
    required this.item,
  }) : super(key: key);

  ///
  final GetChatroomListResponseData item;

  @override
  Widget build(BuildContext context) {
    String passWord = "";

    return SizedBox(
      width: 172,
      height: 264,
      child: GestureDetector(
        onTap: () {
          // Get.toNamed<void>(LivePageKeys.livePlay);
          item.isPrivate == 1
              ? showDialog<dynamic>(
                  context: Get.context!,
                  builder: (BuildContext context) {
                    return AlertDialogs(
                        actionHidden: true,
                        leftText: "忽略",
                        view: Container(
                          height: 160,
                          width: 250,
                          alignment: Alignment.center,
                          color: context.color_white,
                          child: Column(
                            children: [
                              const SizedBox(height: 20),
                              Text('房间密码', style: context.t16.fw500),
                              Container(
                                height: 30,
                                margin:
                                    const EdgeInsets.fromLTRB(12, 20, 12, 20),
                                // alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                        color: context.color_black_50,
                                        width: 0.5)),
                                child: TextField(
                                  onChanged: (v) {
                                    passWord = v;
                                  },
                                  maxLines: 1,
                                  maxLength: 6,
                                  keyboardType: TextInputType.text,
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 0.0),
                                    hintText: '请输入0~6位密码',
                                    counterText: "",
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: BorderSide.none),
                                  ),
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.only(top: 8),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    DSTouchable(
                                        onPress: () {
                                          Get.back<dynamic>();
                                        },
                                        child: const Text("忽略")),
                                    DSTouchable(
                                        onPress: () {
                                          if (passWord == item.password) {
                                            Get.back<dynamic>();
                                            Get.toNamed<void>(
                                                LivePageKeys.livePlay,
                                                parameters: {
                                                  "id": item.chatroomId
                                                      .toString(),
                                                  "url":
                                                      item.recordingUrl ?? "",
                                                  "userId": item.userId ?? "",
                                                  "code": item.code ?? ""
                                                });
                                          } else {
                                            DSToast.show(text: '密码错误');
                                          }
                                        },
                                        child: const Text("确定")),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ));
                  })
              : Get.toNamed<void>(LivePageKeys.livePlay, parameters: {
                  "id": item.chatroomId ?? "",
                  "url": item.recordingUrl ?? "",
                  "userId": item.userId ?? "",
                  "code": item.code ?? ""
                });
        },
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          child: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                      child: DSImage.network(
                    item.bgUrl ?? (item.bgUrls ?? [])[0],
                    height: 264,
                    width: 172,
                    fit: BoxFit.cover,
                  ))
                ],
              ),
              Container(
                padding: const EdgeInsets.only(
                    left: 6, bottom: 12, top: 4, right: 4),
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
                              if (item.recordingUrl == null)
                                Container(
                                    padding: EdgeInsets.zero,
                                    decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(20))),
                                    child: Stack(
                                      children: [
                                        DSImage.asset(
                                          "assets/images/live/img_zhibozhong_bg.png",
                                          width: 54,
                                          height: 18,
                                        ),
                                        Container(
                                          margin: const EdgeInsets.only(top: 2),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              const Icon(Icons.camera,
                                                  size: 10),
                                              Text("直播中",
                                                  style: context.t12
                                                      .color_white(context)),
                                            ],
                                          ),
                                        ),
                                      ],
                                    )),
                              Container(
                                // color: context.color_black_90,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 2, horizontal: 5),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.whatshot_outlined,
                                      color: context.color_white,
                                      size: 10,
                                    ),
                                    if (item.affiliationsCount != null)
                                      Text(
                                        item.affiliationsCount! < 10000
                                            ? "${item.affiliationsCount}人"
                                            : "${(item.affiliationsCount! / 10000).toString().substring(0, 4)}万人",
                                        style: context.t12.color_white(context),
                                      )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        item.isPrivate == 1
                            ? DSImage.asset(
                                "assets/images/live/icon_private.png",
                                height: 18,
                                width: 43)
                            : Container()
                      ],
                    ),
                    Expanded(child: Container()),
                    Container(
                      margin: const EdgeInsets.only(bottom: 4, right: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                              child: Text(
                            item.description ?? "",
                            style: context.t14.color_white(context).fw600,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )),
                          DSImage.asset("assets/images/live/icon_praise.png",
                              width: 20, height: 20),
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
                            child:
                                item.headimg != null && item.headimg!.isNotEmpty
                                    ? DSImage.network(
                                        item.headimg!,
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
                          data: item.name,
                          style: context.t12.color_white(context),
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
      ),
    );
  }
}
