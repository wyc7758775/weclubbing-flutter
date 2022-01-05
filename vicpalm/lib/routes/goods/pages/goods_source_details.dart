import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_source_details_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_source_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/params_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_source_header.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/shimmer.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/chat_detail.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

export 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_source_details_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';

@GetXRouteGetPage(
    name: GoodsPageKeys.goodsSourceDetails, binding: GoodsSourceDetailsBinding)

/// 货源详情
class GoodsSourceDetails extends StatefulWidget {
  ///
  const GoodsSourceDetails({Key? key}) : super(key: key);

  @override
  _GoodsSourceDetailsState createState() => _GoodsSourceDetailsState();
}

class _GoodsSourceDetailsState extends State<GoodsSourceDetails> {
  /// 货源商品控制器
  final controller = Get.find<GoodsSourceDetailsController>();

  /// 商品控制器
  final goodsController = Get.find<GoodsInfoController>();

  /// 商品code
  String? goodsCode;

  /// 商品实体
  final goods = GoodsSourceEntity().obs;

  /// 销售数据
  final saleData = ParamsEntity().obs;

  /// 规格列表
  final specList = <GetGoodsSpecListResponseData>[].obs;

  /// 选中的规格
  final chooseSpec = GoodsSourceSkus().obs;

  /// 规格选项索引
  final attrList = [0, 0].obs;

  @override
  void initState() {
    super.initState();

    goodsCode = Get.parameters["code"].toString();
    // controller.getGoodsSourceFromCacheByCode(goodsCode!, goods);
    // Future.delayed(Duration.zero, () async {
    //   getData();
    // });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      backgroundColor: DSColors.color_F8,
      body: DSLoader(
        request: () async {
          if ((goodsCode ?? "").isEmpty) {
            return const DSLoaderEvent.error(message: "错误的商品Code");
          }
          await getData();
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    Obx(() {
                      final info = goods.value;
                      return SliverPersistentHeader(
                        pinned: true,
                        delegate: GoodsSourceHeader(
                            minHeight: MediaQuery.of(context).padding.top + 50,
                            maxHeight: 350,
                            goods: info.code == null ? null : info),
                      );
                    }),
                    SliverToBoxAdapter(
                      child: getGoodsMessage(),
                    ),
                    SliverToBoxAdapter(
                      child: getSourceData(),
                    ),
                    SliverToBoxAdapter(
                      child: getSourceSkus(),
                    ),
                    SliverToBoxAdapter(
                      child: getIntroduce(),
                    ),
                  ],
                ),
              ),
              getAction(),
            ],
          );
        },
      ),
    );
  }

  /// 刷新
  Future<bool> refresh() async {
    await getData();
    return true;
  }

  /// 读取数据
  Future<void> getData() async {
    final temp = await controller.getGoodsSourceDetailsByCode(goodsCode!);
    goods(temp);
    goodsController.getGoodsSpecLists(goodsCode!).then((value) {
      specList(value);
      setChoose();
    });
    controller.sourceSaleData(goodsCode!, saleData);
  }

  /// 设置选中规格
  void setChoose() {
    String temp = "";
    if (specList.isNotEmpty) {
      temp +=
          "${specList[0].productSpecs![attrList[0]].specCode}=${specList[0].productSpecs![attrList[0]].value}";
      temp += specList.length > 1
          ? "&${specList[1].productSpecs![attrList[1]].specCode}=${specList[1].productSpecs![attrList[1]].value}"
          : "";
    }
    for (final GoodsSourceSkus skus in goods.value.skus ?? []) {
      if (skus.properties == temp) {
        chooseSpec(skus);
      }
    }
  }

  /// 商品信息
  Widget getGoodsMessage() {
    return Obx(() {
      String advisePrice = "";
      String profitStr = "";
      int profit = 0;
      final String title = goods.value.name ?? "";
      final String returnType = goods.value.returnAble == 1 ? "支持退货" : "不支持退货";
      String logistics = "物流商品";

      int? price;
      int stock = 0;
      for (final GoodsSourceSkus skus in goods.value.skus ?? []) {
        stock += skus.stock ?? 0;
        price ??= skus.price!;
        if (price < skus.price!) {
          price = skus.price;
        }
        advisePrice =
            "建议零售价￥${Util.getPriceInFen2yuan((skus.suggestedPrice ?? 0).toString())}";

        /// 因为村哥的方法是分转元，所以多✖️100
        /// 我特么也是服气了，出厂价为0！，这我也要适配
        double earnings = 0;
        if (skus.suggestedPrice! - skus.price! > 0 && skus.price! > 0) {
          earnings =
              (skus.suggestedPrice! - skus.price!) / skus.price! * 100 * 100;
        } else if ((skus.price ?? 0) == 0) {
          earnings = skus.suggestedPrice! * 100 * 100;
        }
        if (profit < earnings) {
          profit = earnings.toInt();
          profitStr = "预计收益+${Util.getPriceInFen2yuan(earnings.toString())}%";
        }
      }

      final String stockStr = "已有${goods.value.agentNum}人代理，库存剩余$stock";

      if (goods.value.typeCode == "virtual") {
        logistics = "虚拟商品";
      } else if (goods.value.typeCode == "deposit") {
        logistics = "定金商品";
      } else if (goods.value.typeCode == "logistics") {
        logistics = "物流商品";
      } else if (goods.value.typeCode == "service") {
        logistics = "到店自提";
      }

      return Container(
        color: DSColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        margin: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 45,
              child: Row(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "￥",
                        style: TextStyle(
                            fontSize: 12, color: DSColors.color_FF6300),
                      ),
                      const SizedBox(
                        width: 3,
                      ),
                      Text(
                        Util.getPriceInFen2yuan((price ?? 0).toString()),
                        style: TextStyle(
                            fontSize: 16, color: DSColors.color_FF6300),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    advisePrice,
                    style: TextStyle(fontSize: 12, color: DSColors.black9),
                  ),
                ],
              ),
            ),
            Text(
              profitStr,
              style: TextStyle(fontSize: 12, color: DSColors.black9),
            ),
            const SizedBox(
              height: 12,
            ),
            Text(
              title,
              style: TextStyle(fontSize: 14, color: DSColors.black6),
            ),
            const SizedBox(
              height: 12,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: DSColors.black9,
                      size: 12,
                    ),
                    const SizedBox(
                      width: 3,
                    ),
                    Text(
                      logistics,
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                  ],
                ),
                Text(
                  stockStr,
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.only(top: 6, bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(20)),
                color: DSColors.color_F8,
              ),
              child: Text(
                returnType,
                style: TextStyle(fontSize: 12, color: DSColors.black9),
              ),
            )
          ],
        ),
      );
    });
  }

  /// 货源数据
  Widget getSourceData() {
    return Obx(() {
      if (saleData.value.agentNum == null) {
        return Shimmer.fromColors(
          baseColor: DSColors.color_D8,
          highlightColor: Colors.white,
          child: Container(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(width: 80, height: 20, color: Colors.white),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                  width: 80, height: 10, color: Colors.white),
                              const SizedBox(height: 16),
                              Container(
                                  width: 60, height: 20, color: Colors.white),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                  width: 80, height: 10, color: Colors.white),
                              const SizedBox(height: 16),
                              Container(
                                  width: 60, height: 20, color: Colors.white),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                  width: 80, height: 10, color: Colors.white),
                              const SizedBox(height: 16),
                              Container(
                                  width: 60, height: 20, color: Colors.white),
                            ],
                          )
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
      final orderNum = saleData.value.orderNum.toString();
      final receiveTime = saleData.value.receiveTime.toString();
      final agentNum = saleData.value.receiveTime.toString();
      final trackingTime = saleData.value.trackingTime.toString();
      return Container(
        padding: const EdgeInsets.all(12),
        color: DSColors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "货源数据",
              style: TextStyle(
                  fontSize: 16,
                  color: DSColors.black,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 12,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "近30天销量",
                      style: TextStyle(color: DSColors.black6, fontSize: 12),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          orderNum,
                          style: TextStyle(
                              fontSize: 18,
                              color: DSColors.black,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "份",
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black3),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "发货时长",
                      style: TextStyle(color: DSColors.black6, fontSize: 12),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          receiveTime,
                          style: TextStyle(
                              fontSize: 18,
                              color: DSColors.black,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "天",
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black3),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "平均$trackingTime天到货",
                      style: TextStyle(color: DSColors.black9, fontSize: 10),
                    )
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "近30天代理",
                      style: TextStyle(color: DSColors.black6, fontSize: 12),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          agentNum,
                          style: TextStyle(
                              fontSize: 18,
                              color: DSColors.black,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "人",
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black3),
                        ),
                      ],
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
      );
    });
  }

  /// 货源规格
  Widget getSourceSkus() {
    return DSTouchable(
      onPress: showSkus,
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: DSColors.color_F8)),
          color: DSColors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "货源规格",
              style: TextStyle(
                  color: DSColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
            Icon(
              Icons.keyboard_arrow_right,
              size: 20,
              color: DSColors.color_E5,
            ),
          ],
        ),
      ),
    );
  }

  /// 弹出规格
  void showSkus() {
    final Widget content = Obx(() {
      final String image =
          Commons.getGoodsImg(goods.value.fileJson ?? "").isNotEmpty
              ? Commons.getGoodsImg(goods.value.fileJson ?? "")[0].toString()
              : "";

      final int price = chooseSpec.value.suggestedPrice ?? 0;
      final int stock = chooseSpec.value.stock ?? 0;

      String profitStr = "";
      final double earnings =
          (chooseSpec.value.suggestedPrice! - chooseSpec.value.price!) /
              ((chooseSpec.value.price ?? 0) == 0
                  ? 1
                  : (chooseSpec.value.price ?? 0)) *
              100 *
              100;
      profitStr = "预计收益+${Util.getPriceInFen2yuan(earnings.toString())}%";

      return Container(
        height: MediaQuery.of(context).size.height / 2,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            color: DSColors.white),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 100,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: DSColors.color_E5)),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(8)),
                      child: Image.network(
                        image,
                        fit: BoxFit.cover,
                        width: 80,
                        height: 80,
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "￥",
                              style: TextStyle(
                                  color: DSColors.color_FF3B30, fontSize: 12),
                            ),
                            Text(
                              Util.getPriceInFen2yuan(price.toString()),
                              style: TextStyle(
                                  color: DSColors.color_FF3B30, fontSize: 14),
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            Text(
                              "建议零售",
                              style: TextStyle(
                                  fontSize: 12, color: DSColors.black9),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              profitStr,
                              style:
                                  TextStyle(fontSize: 12, color: DSColors.red),
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Text(
                          "库存$stock",
                          style:
                              TextStyle(fontSize: 10, color: DSColors.black9),
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Text(
                          "货源规格详情",
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black3),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Container(
                height: 0.5,
                color: DSColors.borderColor,
              ),
              Column(
                children: specList.asMap().keys.map((index) {
                  return Container(
                    constraints: const BoxConstraints(
                      minHeight: 80,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          chooseSpec.value.name ?? "",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 14),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Wrap(
                                spacing: 10,
                                runSpacing: 8,
                                children: (specList[index].productSpecs ?? [])
                                    .asMap()
                                    .keys
                                    .map((i) {
                                  return DSTouchable(
                                    onPress: () {
                                      attrList[index] = i;
                                      setChoose();
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(3)),
                                          color: attrList[index] == i
                                              ? DSColors.primaryColor
                                              : DSColors.color_E5),
                                      child: Text(
                                        specList[index]
                                                .productSpecs![i]
                                                .value ??
                                            "",
                                        style: TextStyle(
                                            fontSize: 10,
                                            color: attrList[index] == i
                                                ? DSColors.white
                                                : DSColors.black3),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  );
                }).toList(),
              )
            ],
          ),
        ),
      );
    });

    showMaterialModalBottomSheet<dynamic>(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return content;
        });
  }

  /// 商品介绍
  Widget getIntroduce() {
    return Obx(() {
      if (goods.value.fileJson == null) {
        return Shimmer.fromColors(
          baseColor: DSColors.color_D8,
          highlightColor: Colors.white,
          child: Container(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(width: 80, height: 20, color: Colors.white),
                      const SizedBox(height: 12),
                      Row(children: [
                        Expanded(
                            child: Container(
                          height: 10,
                          color: Colors.white,
                        ))
                      ]),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(children: [
                        Expanded(
                            child: Container(
                          height: 10,
                          color: Colors.white,
                        ))
                      ]),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(children: [
                        Expanded(
                            child: Container(
                          height: 10,
                          color: Colors.white,
                        ))
                      ]),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      }
      return Container(
        padding: const EdgeInsets.all(12),
        color: DSColors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "图文详情",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: DSColors.black),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              goods.value.description ?? goods.value.introduce ?? "",
              style: TextStyle(fontSize: 14, color: DSColors.black3),
            ),
            const SizedBox(
              height: 10,
            ),
            // Column(
            //   children: Commons.getGoodsImg(goods.value.fileJson ?? "",
            //           $mapName: "longPicture")
            //       .map((dynamic url) {
            //     // return Image.network(
            //     //   url.toString(),
            //     //   fit: BoxFit.fitWidth,
            //     // );
            //     return Container();
            //   }).toList(),
            // )
          ],
        ),
      );
    });
  }

  /// 操作
  Widget getAction() {
    return Container(
      height: 50 + MediaQuery.of(context).padding.bottom,
      padding: EdgeInsets.only(
          left: 12, right: 12, bottom: MediaQuery.of(context).padding.bottom),
      child: goods.value.storeCode ==
              Get.find<UserController>().userInfo.merchantCode
          ? DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(GoodsManagePageKeys.goodsForm, arguments: {
                  'sceneType': GoodsPublishSceneType.productEdit,
                  'code': goods.value.code ?? "",
                  'isVirtual': GoodsManageConstantsKeys.typeCodeVirtualList
                      .contains(goods.value.typeCode ?? ""),
                });
              },
              child: Container(
                height: 44,
                color: DSColors.black3,
                child: Center(
                  child: Text(
                    "编辑货源",
                    style: TextStyle(color: DSColors.white, fontSize: 14),
                  ),
                ),
              ))
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    DSTouchable(
                      onPress: () {
                        toCompany();
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSIcon(
                            icon: Iconfont.iconCompany,
                            color: DSColors.black9,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "企业主页",
                            style:
                                TextStyle(fontSize: 8, color: DSColors.black9),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 30,
                    ),
                    DSTouchable(
                      onPress: () {
                        toIm();
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSIcon(
                            icon: Iconfont.iconContact,
                            color: DSColors.black9,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "聊天",
                            style:
                                TextStyle(fontSize: 8, color: DSColors.black9),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    DSTouchable(
                      onPress: () {
                        showTips(isAll: false);
                      },
                      child: Container(
                        height: 30,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: DSColors.primaryColor,
                          borderRadius: const BorderRadius.all(
                            Radius.circular(20),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "货源代理",
                            style: TextStyle(
                              fontSize: 14,
                              color: DSColors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    DSTouchable(
                      onPress: () {
                        showTips(isAll: true);
                      },
                      child: Container(
                        height: 30,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: DSColors.primaryColor,
                          borderRadius: const BorderRadius.all(
                            Radius.circular(20),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "整店货源代理",
                            style: TextStyle(
                              fontSize: 14,
                              color: DSColors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
    );
  }

  /// 跳转企业
  void toCompany() {
    Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
        arguments: goods.value.storeCode ?? "");
  }

  /// 跳转IM
  void toIm() {
    Get.toNamed<void>(
      IMPageKeys.imChatDetail,
      arguments: IMChatDetailPageProps(
        id: goods.value.store!.id!,
        type: EMConversationType.GroupChat,
      ),
    );
  }

  /// 提示
  void showTips({bool isAll = false}) {
    DSDialog.show(
        titleText: "提示",
        messageText: !isAll ? "是否申请代理此货源" : "是否一键申请代理此店货源",
        onConfirm: () {
          if (isAll) {
            sourceDelegateAll();
          } else {
            sourceDelegate();
          }
        });
  }

  /// 货源代理
  void sourceDelegate() async {
    if (await controller.sourceDelegate(goodsCode!)) {
      showDelegateSuccess();
    }
  }

  /// 整店货源代理
  void sourceDelegateAll() async {
    final temp =
        await controller.sourceDelegateAll(goods.value.store?.code ?? "");

    final result = temp!.data!;

    if (result.isNotEmpty) {
      showDelegateSuccess();
    } else {
      DSToast.show(text: "当前店铺的货源已经全部代理完成，请勿重复代理");
    }
  }

  void showDelegateSuccess() {
    DSDialog.show(
        titleText: "申请成功",
        messageText: "待品牌厂家审批申请，通过后可查看出厂价并二次编辑开始售卖",
        cancelText: "前往查看",
        confirmText: "完成",
        onCancel: () {
          Get.toNamed<dynamic>(GoodsManagePageKeys.goodsMange);
        },
        onConfirm: () {});
  }
}
