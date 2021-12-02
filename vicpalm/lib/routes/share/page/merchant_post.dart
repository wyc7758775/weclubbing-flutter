import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/merchant_poster_template_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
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

  /// 海报模板数据
  final templateList = <MerchantPosterTemplateEntity>[].obs;

  /// 海报图片Url
  final posterUrl = "".obs;

  /// 名片ID，
  final clerkId = ((Get.arguments as Map)["clerkId"] ?? "").toString();

  final eventCodes = <String>[];

  @override
  void initState() {
    super.initState();

    getData();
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
          eventCodes: eventCodes);
      Future.delayed(const Duration(seconds: 1), () {
        posterUrl(poster.url ?? "");
      });
    }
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
              Expanded(child: getGoods()),
              Obx(() {
                return toolType.value == 0 ? getTool() : getModel();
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
          const SizedBox(height: 12),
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
                  size: 20,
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

  Widget getGoods() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: Obx(() {
          print(posterUrl.value);
          if (posterUrl.isEmpty) {
            return Container();
          }
          return Container(
            decoration: BoxDecoration(
                image: DecorationImage(
              image: NetworkImage(posterUrl.value),
            )),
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
}
