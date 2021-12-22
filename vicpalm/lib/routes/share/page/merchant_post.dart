import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/merchant_poster_template_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';

@GetXRouteGetPage(name: SharePageKeys.merchantPost, binding: CompanyBinding)

/// 企业海报
class MerchantPost extends StatefulWidget {
  ///
  const MerchantPost({Key? key}) : super(key: key);

  @override
  _MerchantPostState createState() => _MerchantPostState();
}

class _MerchantPostState extends State<MerchantPost> {
  /// 企业code
  final String merchantCode = (Get.arguments as Map)["data"].toString();

  /// 控制器
  final controller = Get.find<CompanyController>();

  /// 海报工具页面
  final toolType = 0.obs;

  /// 海报工具索引
  final modelType = 0.obs;

  /// 背景索引
  final backGroundIndex = 0.obs;

  /// 类型索引
  final typeIndex = 0.obs;

  /// 二维码索引
  final qrCodeIndex = 0.obs;

  /// 显示合伙人姓名
  final showPartnerName = true.obs;

  /// 显示合伙人电话
  final showPartnerPhone = true.obs;

  /// 海报模板数据
  final templateList = <MerchantPosterTemplateEntity>[].obs;

  /// 海报图片Url
  final posterUrl = "".obs;

  /// 名片ID，
  final clerkId = ((Get.arguments as Map)["clerkId"] ?? "").toString();

  /// 分享数据
  final ShareCallbackEntity shareData =
      Get.arguments["shareData"] as ShareCallbackEntity;

  final eventCodes = <String>[];

  late DSOverlayFutureFunc loading;

  @override
  void initState() {
    super.initState();

    getData();
  }

  /// 读取图片信息
  void loadImage(String url, Function loadBack) {
    final Image image = Image.network(url);
    image.image
        .resolve(const ImageConfiguration())
        .addListener(ImageStreamListener(
      (ImageInfo info, bool _) {
        loadBack(info);
      },
    ));
  }

  void getData() {
    getTemplate().then((value) {
      getPoster();
    });
  }

  Future<void> getTemplate() async {
    final value = await controller.getMerchantPostTemplate();
    templateList(value);
  }

  Future<void> getPoster() async {
    if (templateList[typeIndex.value].xList != null) {
      final templateCode = templateList[typeIndex.value]
              .xList![backGroundIndex.value]
              .templateCode ??
          "";
      final poster = await controller.getMerchantPoster(
        templateCode: templateCode,
        merchantCode: merchantCode,
        eventCodes: eventCodes,
        clerkId: clerkId.isNotEmpty ? clerkId : null,
        showPhone: showPartnerPhone.value ? "1" : "0",
        showName: showPartnerName.value ? "1" : "0",
      );

      if ((poster.url ?? "").isEmpty) {
        DSToast.show(text: "生成海报失败，请稍后再试");
        return;
      }

      loading = DSToast.show(
          type: DSToastType.loading,
          text: "正在制作...",
          duration: const Duration(seconds: 10));

      checkPostBack(poster.url ?? "");
    }
  }

  void checkPostBack(String poster) {
    loadImage(poster, (ImageInfo info) {
      if (info.image.width > 0) {
        loading();
        posterUrl(poster);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showAppBar: false,
        body: Container(
          color: DSColors.color_21282f,
          child: Column(
            children: [
              getAppBar(),
              Expanded(
                  child: Stack(
                children: [
                  getGoods(),
                  DSTouchable(
                      onPress: () {
                        toolType(0);
                      },
                      child: Container())
                ],
              )),
              Obx(() {
                return toolType.value == 0
                    ? getTool()
                    : toolType.value == 1
                        ? getModel()
                        : toolType.value == 2
                            ? getQRCode()
                            : toolType.value == 3
                                ? getPartner()
                                : getShareView();
              }),
            ],
          ),
        ));
  }

  Widget getAppBar() {
    return Container(
      margin:
          EdgeInsets.only(top: MediaQueryData.fromWindow(window).padding.top),
      height: kToolbarHeight,
      padding: const EdgeInsets.only(left: 26, right: 22),
      child: Row(
        children: [
          DSTouchable(
              onPress: () {
                Get.back<dynamic>();
              },
              child: Icon(
                Icons.clear,
                size: 25,
                color: DSColors.white,
              )),
          Expanded(child: Container()),
          DSTouchable(
              onPress: () {
                if (templateList.isEmpty || posterUrl.isEmpty) {
                  DSToast.show(text: "正在制作海报，请稍等");
                  return;
                }

                Get.toNamed<dynamic>(SharePageKeys.merchantPosterShow,
                    arguments: {
                      "poster": posterUrl.value,
                      "type": templateList[typeIndex.value].groupName,
                      "bgPreviews": templateList[typeIndex.value].bgPreview,
                    });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: DSColors.primaryColor,
                ),
                child: Text(
                  "制作预览",
                  style: TextStyle(color: DSColors.white, fontSize: 14),
                ),
              )),
          const SizedBox(width: 26),
          DSTouchable(
              onPress: () {
                if (templateList.isEmpty || posterUrl.isEmpty) {
                  DSToast.show(text: "正在制作海报，请稍等");
                  return;
                }
                toolType(9);
              },
              child: DSIcon(
                icon: Iconfont.iconShareBack,
                size: 25,
                color: DSColors.white,
              )),
        ],
      ),
    );
  }

  Widget getTool() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Text(
            "模板工具",
            style: TextStyle(fontSize: 14, color: DSColors.black3),
          ),
          const SizedBox(height: 24),
          Expanded(
              child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              DSTouchable(
                  onPress: () {
                    toGoodsPicker();
                  },
                  child: Column(
                    children: [
                      Icon(
                        Icons.shopping_bag_outlined,
                        color: DSColors.black3,
                        size: 20,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "更换商品",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      )
                    ],
                  )),
              DSTouchable(
                  onPress: () {
                    toolType(1);
                  },
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/images/merchant/icon_merchant_class_more.png",
                        width: 20,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "修改模板",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      )
                    ],
                  )),
              if (clerkId.isNotEmpty)
                DSTouchable(
                    onPress: () {
                      toolType(2);
                    },
                    child: Column(
                      children: [
                        Image.asset(
                          "assets/images/merchant/icon_merchant_class_more.png",
                          width: 20,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "二维码",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 14),
                        )
                      ],
                    )),
              if (clerkId.isNotEmpty)
                DSTouchable(
                    onPress: () {
                      toolType(3);
                    },
                    child: Column(
                      children: [
                        Image.asset(
                          "assets/images/merchant/icon_merchant_class_more.png",
                          width: 20,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "合伙人信息",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 14),
                        )
                      ],
                    )),
            ],
          )),
          Text(
            "打印线下物料请先点击\"制作预览\"",
            style: TextStyle(color: DSColors.black6, fontSize: 14),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Future<void> toGoodsPicker() async {
    Get.toNamed<dynamic>(SharePageKeys.merchantPostGoodsPicker,
            parameters: {"merchantCode": merchantCode, "clerkId": clerkId})!
        .then((dynamic value) {
      eventCodes.clear();
      eventCodes.addAll(value as List<String>);
      if (eventCodes.isNotEmpty) {
        getPoster();
      }
    });
  }

  /// 修改模板
  Widget getModel() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          DSTouchable(
              onPress: () {
                toolType(0);
              },
              child: Container(
                padding: const EdgeInsets.only(left: 24),
                child: Icon(
                  Icons.keyboard_arrow_left_outlined,
                  size: 25,
                  color: DSColors.black3,
                ),
              )),
          const SizedBox(height: 12),
          Expanded(child: SingleChildScrollView(
            child: Obx(() {
              if (modelType.value == 0) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: templateList.asMap().keys.map((index) {
                      final item = templateList[index];
                      String image = "";
                      for (final temp in (item.mediaImg ??
                          <MerchantPosterTemplateMediaImg>[])) {
                        if (typeIndex.value == index) {
                          if (temp.mediaName == "blue") {
                            image = temp.url ?? "";
                          }
                        } else {
                          if (temp.mediaName == "gray") {
                            image = temp.url ?? "";
                          }
                        }
                      }
                      return DSTouchable(
                        onPress: () {
                          backGroundIndex(0);
                          typeIndex(index);
                          getPoster();
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 24),
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: DSImage.network(
                                  image,
                                  fit: BoxFit.cover,
                                  width: 50,
                                  height: 60,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.name ?? "",
                                style: TextStyle(
                                    color: DSColors.black3, fontSize: 12),
                              )
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              } else {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: (templateList[typeIndex.value].xList ?? [])
                        .asMap()
                        .keys
                        .map((index) {
                      final item = templateList[typeIndex.value].xList![index];
                      final image = item.data?.background?.url ?? "";
                      return DSTouchable(
                        onPress: () {
                          backGroundIndex(index);
                          getPoster();
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 24),
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: DSImage.network(
                                  image,
                                  fit: BoxFit.cover,
                                  width: 50,
                                  height: 60,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                templateList[typeIndex.value].name ?? "",
                                style: TextStyle(
                                    color: backGroundIndex.value == index
                                        ? DSColors.primaryColor
                                        : DSColors.black3,
                                    fontSize: 12),
                              )
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              }
            }),
          )),
          getTab(),
        ],
      ),
    );
  }

  /// 二维码
  Widget getQRCode() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Obx(() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSTouchable(
                    onPress: () {
                      toolType(0);
                    },
                    child: Container(
                      padding: const EdgeInsets.only(left: 24),
                      child: Icon(
                        Icons.keyboard_arrow_left_outlined,
                        size: 25,
                        color: DSColors.black3,
                      ),
                    )),
                DSTouchable(
                    onPress: () {
                      toolType(0);
                      getPoster();
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Text(
                        "确定",
                        style: TextStyle(color: DSColors.black3, fontSize: 12),
                      ),
                    ))
              ],
            ),
            const SizedBox(height: 12),
            DSTouchable(
                onPress: () {
                  qrCodeIndex(0);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                            color: DSColors.borderColor, width: 0.5)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        qrCodeIndex.value == 0
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        size: 20,
                        color: DSColors.primaryColor,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "显示名片二维码",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      ),
                    ],
                  ),
                )),
            DSTouchable(
                onPress: () {
                  qrCodeIndex(1);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                            color: DSColors.borderColor, width: 0.5)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        qrCodeIndex.value == 1
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        size: 20,
                        color: DSColors.primaryColor,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "只显示商城二维码",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      ),
                    ],
                  ),
                ))
          ],
        );
      }),
    );
  }

  /// 合伙人
  Widget getPartner() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Obx(() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSTouchable(
                    onPress: () {
                      toolType(0);
                    },
                    child: Container(
                      padding: const EdgeInsets.only(left: 24),
                      child: Icon(
                        Icons.keyboard_arrow_left_outlined,
                        size: 25,
                        color: DSColors.black3,
                      ),
                    )),
                DSTouchable(
                    onPress: () {
                      toolType(0);
                      getPoster();
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Text(
                        "确定",
                        style: TextStyle(color: DSColors.black3, fontSize: 12),
                      ),
                    ))
              ],
            ),
            const SizedBox(height: 12),
            DSTouchable(
                onPress: () {
                  qrCodeIndex(0);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                            color: DSColors.borderColor, width: 0.5)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "显示合伙人姓名",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      ),
                      CupertinoSwitch(
                          activeColor: DSColors.primaryColor,
                          value: showPartnerName.value,
                          onChanged: (value) {
                            showPartnerName(value);
                          })
                    ],
                  ),
                )),
            DSTouchable(
                onPress: () {
                  qrCodeIndex(1);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                            color: DSColors.borderColor, width: 0.5)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "只显示商城二维码",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      ),
                      CupertinoSwitch(
                          activeColor: DSColors.primaryColor,
                          value: showPartnerPhone.value,
                          onChanged: (value) {
                            showPartnerPhone(value);
                          })
                    ],
                  ),
                ))
          ],
        );
      }),
    );
  }

  Widget getShareView() {
    const shareData = [
      {"title": "微信", "icon": "assets/images/share/wfriend@3x.png"},
      {"title": "朋友圈", "icon": "assets/images/share/pengyouquan@3x.png"},
      {"title": "保存到本地", "icon": "assets/images/share/share_link@3x.png"}
    ];

    return Container(
      height: 180,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: DSColors.white,
            ),
            child: Column(
              children: [
                const SizedBox(height: 8),
                Text(
                  "分享海报",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: shareData.asMap().keys.map((index) {
                    return DSTouchable(
                        onPress: () {
                          click(index);
                        },
                        child: Column(
                          children: [
                            Image.asset(
                              shareData[index]["icon"].toString(),
                              width: 30,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              shareData[index]["title"].toString(),
                              style: TextStyle(
                                  color: DSColors.black3, fontSize: 12),
                            ),
                          ],
                        ));
                  }).toList(),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
          Container(
            height: 12,
            color: DSColors.color_F2,
          ),
          DSTouchable(
            onPress: () {
              toolType(0);
            },
            child: Container(
              height: 45,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: DSColors.white),
              child: Text(
                "取消",
                style: TextStyle(color: DSColors.black6, fontSize: 14),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget getGoods() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: Obx(() {
          if (posterUrl.isEmpty) {
            return Container();
          }
          return Container(
            decoration: BoxDecoration(
                image: DecorationImage(
              image: NetworkImage(posterUrl.value),
            )),
            alignment: Alignment.bottomRight,
          );
        }),
      ),
    );
  }

  Widget getTab() {
    List<Widget> list = [];
    final titles = ["类型", "背景"];
    for (int i = 0; i < titles.length; i++) {
      final item = titles[i];
      list.add(DSTouchable(onPress: () {
        modelType(i);
      }, child: Obx(() {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              item,
              style: TextStyle(
                  fontSize: 15,
                  color: i == modelType.value
                      ? DSColors.primaryColor
                      : DSColors.black3),
            ),
            const SizedBox(height: 4),
            if (i == modelType.value)
              Container(
                width: 20,
                height: 3,
                color: DSColors.primaryColor,
              )
          ],
        );
      })));
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      color: DSColors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: list,
      ),
    );
  }

  ///
  Future<void> click(int index) async {
    //TODO 大帝，在这里写分享商品
    if (index == 0) {
      /// 会话
      ShareUtil().shareImage(image: posterUrl.value);
    } else if (index == 1) {
      /// 朋友圈
      ShareUtil().shareImage(image: posterUrl.value, scene: WXScene.TIMELINE);
    } else if (index == 2) {
      await Util.save(url: posterUrl.value);
      // DSToast.show(
      //   text: '海报已保存到相册',
      // );
    }
  }
}
