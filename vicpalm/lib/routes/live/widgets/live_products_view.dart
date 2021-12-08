import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_chat_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/inre_ward_response.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_chat_send_product_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///  直播间商品视图
class LiveProductsView extends StatelessWidget {
  ///
  LiveProductsView({Key? key}) : super(key: key);

  ///  切换企业/商品列表
  final changeStatus = false.obs;

  /// 商品分类索引
  final controller = Get.find<LivePlayController>();

  ///  聊天室控制器
  final liveChatController = Get.find<LiveChatController>();

  ///  列表控制器
  final listController = DSListController<InreWardResponseList>();

  ///  购物车控制器
  final shoppingCartController = Get.find<ShoppingCartController>();

  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height * 0.6,
        padding: EdgeInsets.only(
            bottom: MediaQueryData.fromWindow(window).padding.bottom),
        decoration: BoxDecoration(
            color: DSColors.white,
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12), topRight: Radius.circular(12))),
        child: Obx(() => Column(
              children: [
                // 商家列表大于1显示头部切换企业和分类 否则直接显示商品  没有商品就显示空白页
                controller.merchantList.length > 1
                    ? Container(
                        margin: const EdgeInsets.fromLTRB(12, 20, 0, 0),
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12))),
                        child: Column(
                          children: [
                            Row(children: [
                              const SizedBox(width: 12),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: DSImage.network(
                                  controller
                                          .merchantList[
                                              controller.selectMerchant]
                                          .merchant
                                          ?.headimg ??
                                      "",
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                  child: Text(
                                controller
                                        .merchantList[controller.selectMerchant]
                                        .merchant
                                        ?.name ??
                                    "",
                                style: context.t14,
                                overflow: TextOverflow.ellipsis,
                              )),
                              const SizedBox(width: 60),
                              DSTouchable(
                                onPress: () {
                                  changeStatus(true);
                                },
                                child: Text(
                                  "更换企业",
                                  style: context.t14.color_2e6dff(context),
                                ),
                              ),
                              Icon(Icons.arrow_forward_ios,
                                  color: DSColors.black9, size: 14),
                              const SizedBox(width: 12),
                            ]),
                            Container(
                                margin:
                                    const EdgeInsets.symmetric(vertical: 12),
                                height: 1,
                                color: DSColors.black12),
                          ],
                        ),
                      )
                    : Container(),
                if (changeStatus.value)
                  //  选择企业
                  Expanded(
                      child: SingleChildScrollView(
                          padding: EdgeInsets.only(
                              bottom: MediaQueryData.fromWindow(window)
                                  .padding
                                  .bottom),
                          child: chooseCompany(context))),
                // 是否显示分类
                if (!changeStatus.value &&
                    // controller.type.typeList.isNotEmpty &&
                    controller.merchantList.isNotEmpty &&
                    controller
                            .merchantList[controller.selectMerchant].eventNum !=
                        null &&
                    controller
                            .merchantList[controller.selectMerchant].eventNum! >
                        0)
                  getTab(),
                if (!changeStatus.value)
                  //是否显示商品
                  Expanded(
                    child: Stack(
                      children: [
                        DSList<InreWardResponseList>.list(
                            listController: listController,
                            requestNetworkData: (int page) async {
                              final result =
                                  await controller.getData(pageIndex: "$page");
                              return DSListRequestNetworkResult<
                                  InreWardResponseList>(
                                noMore: result.page == page,
                                data: result.xList ?? [],
                              );
                            },
                            itemBuilder:
                                (InreWardResponseList item, int index) {
                              return getGoods(item, context);
                            }),
                        //购物车小图标
                        Positioned(
                            bottom: 70,
                            right: 16,
                            child: DSTouchable(
                              onPress: () {
                                Get.toNamed<dynamic>(
                                    GoodsPageKeys.shoppingCartPage);
                              },
                              child: Obx(
                                () => DSBadge(
                                  content: shoppingCartController.count,
                                  child: DSImage.asset(
                                    "assets/images/live/live_shop.png",
                                    width: 60,
                                    height: 60,
                                  ),
                                ),
                              ),
                            ))
                      ],
                    ),
                  ),
              ],
            )));
  }

  ///  选择企业视图
  Widget chooseCompany(BuildContext context) {
    return Column(
        children: controller.merchantList
            .asMap()
            .entries
            .map((e) => DSTouchable(
                  onPress: () {
                    controller.selectMerchant = e.key;
                    changeStatus(false);
                    //更换
                    controller
                        .getType()
                        .then((value) => listController.refresh());
                  },
                  child: Obx(() {
                    e.key == controller.selectMerchant
                        ? BorderRadius.circular(8)
                        : null;
                    return Container(
                        alignment: Alignment.center,
                        margin: const EdgeInsets.only(left: 8, right: 8),
                        padding: const EdgeInsets.fromLTRB(8, 20, 12, 20),
                        decoration: BoxDecoration(
                          borderRadius: e.key == controller.selectMerchant
                              ? BorderRadius.circular(8)
                              : null,
                          border: e.key != controller.selectMerchant
                              ? Border(
                                  bottom: BorderSide(
                                      width: 0.5, color: DSColors.black9))
                              : Border.all(color: DSColors.main_color_blue),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: DSImage.network(
                                    e.value.merchant?.headimg ?? "",
                                    width: 30,
                                    height: 30,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      e.value.clerk?.merchantName ?? "",
                                      overflow: TextOverflow.ellipsis,
                                      style: context.t14,
                                    ),
                                    SizedBox(
                                      width: 200,
                                      height: 20,
                                      child: Row(
                                        children: [
                                          Flexible(
                                            child: Text(
                                              e.value.clerk?.name ?? "",
                                              overflow: TextOverflow.ellipsis,
                                              style: context.t12
                                                  .color_858c96(context),
                                            ),
                                          ),
                                          if (e.value.clerk?.role != 2)
                                            Container(
                                              margin: const EdgeInsets.only(
                                                  left: 4),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 4),
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: DSColors
                                                          .color_FF6300)),
                                              child: Text(
                                                // 0 代表合伙人  1 代表事业合伙人
                                                e.value.clerk?.role == 0
                                                    ? "共享合伙人"
                                                    : e.value.clerk?.role == 1
                                                        ? "事业合伙人"
                                                        : "",
                                                style: context.t11
                                                    .color_ff6300(context),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ],
                        ));
                  }),
                ))
            .toList());
  }

  ///  分类tab
  Widget getTab() {
    if ((controller.type.typeList ?? []).isNotEmpty) {
      List<Widget> list = controller.type.typeList!.asMap().keys.map((index) {
        return Obx(() {
          return DSTagTheme(
              data: DSTagThemeData(
                color: controller.selectType == index
                    ? DSColors.primaryColor
                    : DSColors.black26,
                titleStyle: TextStyle(
                    color: controller.selectType == index
                        ? DSColors.white
                        : DSColors.black,
                    fontSize: 12),
              ),
              child: DSTag(
                click: () {
                  controller.selectType = index;
                  listController.refresh();
                },
                title: controller.type.typeList![index].name ?? "",
              ));
        });
      }).toList();
      return Container(
        height: 40,
        padding: const EdgeInsets.only(bottom: 12, left: 12, right: 12),
        child: Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Wrap(
                  spacing: 15,
                  children: list,
                ),
              ),
            ),
            DSTouchable(
              onPress: () {
                List<CompanyGoodsTypeList> list = [];

                for (var temp
                    in controller.type.typeList ?? <EventTypesTypeList>[]) {
                  var companyGoodsTypeList = CompanyGoodsTypeList();
                  companyGoodsTypeList.code = temp.code;
                  companyGoodsTypeList.count = temp.count;
                  companyGoodsTypeList.name = temp.name;
                  list.add(companyGoodsTypeList);
                }

                Get.toNamed<dynamic>(
                  CompanyPageKeys.merchantGoodsClass,
                  arguments: list,
                )!
                    .then((dynamic value) {
                  try {
                    controller.selectType = int.parse(value.toString());
                    DSPopup.show(
                      child: Container(
                        decoration: BoxDecoration(
                            color: DSColors.white,
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12))),
                        height: MediaQuery.of(Get.context!).size.height * 0.6,
                        child: LiveProductsView(),
                      ),
                    );
                  } on Exception catch (e) {
                    Logger().debug(e);
                  }
                });
              },
              child: DSImage.asset(
                "assets/images/merchant/icon_merchant_class_more.png",
                width: 20,
              ),
            ),
          ],
        ),
      );
    }
    return Container();
  }

  ///  商品item
  Widget getGoods(InreWardResponseList item, BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12.0, 12.0, 12.0, 0),
      padding: const EdgeInsets.only(bottom: 12.0),
      decoration: BoxDecoration(
          border:
              Border(bottom: BorderSide(width: 1, color: DSColors.black12))),
      child: DSTouchable(
        onPress: () {
          Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
              parameters: {"code": item.code ?? ""});
        },
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: DSImage.network(
                Commons.getGoodsImg(item.fileJson)[0] as String,
                height: 80,
                width: 80,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
                child: SizedBox(
              height: 80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title ?? "",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.t14,
                  ),
                  Row(
                    children: [
                      Text(
                        "¥ ${item.minPriceYuan}",
                        style: context.t14.color_red(context),
                      ),
                      Expanded(child: Container()),
                      DSTouchable(
                          onPress: () {
                            final _product = LiveChatSendProductEntity()
                              ..id = item.id
                              ..code = item.code
                              ..title = item.title
                              ..imgUrl = Commons.getGoodsImg(item.fileJson)[0]
                                  as String
                              ..maxPrice = item.maxPrice
                              ..minPrice = item.minPrice
                              ..total = item.total
                              ..totalNum = item.totalNum;
                            liveChatController.sendProductMessage(_product);
                          },
                          child: const Icon(Icons.share)),
                      const SizedBox(width: 12),
                      const Icon(Icons.shopping_cart_outlined),
                    ],
                  )
                ],
              ),
            )),
          ],
        ),
      ),
      // child: ,
    );
  }
}
