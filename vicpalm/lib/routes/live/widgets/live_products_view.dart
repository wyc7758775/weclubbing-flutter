import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/inre_ward_response.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/merchant_clerk.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///  直播间商品视图
class LiveProductsView extends StatelessWidget {
  ///
  LiveProductsView(
      {Key? key,
      required this.merchantList,
      this.type,
      this.index = 0,
      this.onChangedMerchant,
      this.onChangedTab})
      : super(key: key);

  ///  商家列表
  final List<MerchantClerk> merchantList;

  ///  分类
  final EventTypesEntity? type;

  ///  初始下标
  final int? index;

  /// 企业改变
  final Function(int)? onChangedMerchant;

  /// tab改变
  final Function(int)? onChangedTab;

  ///  切换企业/商品列表
  final changeStatus = false.obs;

  ///  选择商家下标
  final _index = 0.obs;

  /// 商品分类索引
  final classIndex = 0.obs;

  /// 商品分类索引
  final controller = Get.find<LivePlayController>();

  @override
  Widget build(BuildContext context) {
    _index(index);
    return Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: BoxDecoration(
            color: DSColors.white,
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12), topRight: Radius.circular(12))),
        // 商家列表大于1显示头部切换企业和分类 否则直接显示商品  没有商品就显示空白页
        child: Obx(() => Column(
              children: [
                merchantList.length > 1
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
                                  merchantList[_index.value]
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
                                merchantList[_index.value].merchant?.name ?? "",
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
                    : Container(width: 100, height: 100, color: DSColors.black),
                if (changeStatus.value)
                  //  选择企业
                  SingleChildScrollView(child: chooseCompany(context)),
                if (!changeStatus.value) getTab(),
                Expanded(
                  child: DSList<InreWardResponseList>.list(
                      requestNetworkData: (int page) async {
                    final result = await controller.getData();
                    return DSListRequestNetworkResult<InreWardResponseList>(
                      noMore: result.page == page,
                      data: result.xList ?? [],
                    );
                  }, itemBuilder: (InreWardResponseList item, int index) {
                    return Container(height: 50);
                  }),
                ),
              ],
            )));
  }

  ///  选择企业视图
  Widget chooseCompany(BuildContext context) {
    return Column(
        children: merchantList
            .asMap()
            .entries
            .map((e) => DSTouchable(
                  onPress: () {
                    _index(e.key);
                    changeStatus(false);
                    if (onChangedMerchant != null) {
                      onChangedMerchant!(_index.value);
                    }
                  },
                  child: Obx(() {
                    e.key == _index.value ? BorderRadius.circular(8) : null;
                    return Container(
                        alignment: Alignment.center,
                        margin: const EdgeInsets.only(left: 8, right: 8),
                        padding: const EdgeInsets.fromLTRB(8, 20, 12, 20),
                        decoration: BoxDecoration(
                          borderRadius: e.key == _index.value
                              ? BorderRadius.circular(8)
                              : null,
                          border: e.key != _index.value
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
    if (type != null) {
      List<Widget> list = type!.typeList.asMap().keys.map((index) {
        return Obx(() {
          return DSTagTheme(
              data: DSTagThemeData(
                color: classIndex.value == index
                    ? DSColors.primaryColor
                    : DSColors.black26,
                titleStyle: TextStyle(
                    color: classIndex.value == index
                        ? DSColors.white
                        : DSColors.black,
                    fontSize: 12),
              ),
              child: DSTag(
                click: () {
                  classIndex(index);
                  if (onChangedTab != null) {
                    onChangedTab!(classIndex.value);
                  }
                },
                title: type!.typeList[index].name ?? "",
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
                print("a");
              },
              child: Icon(
                Icons.view_quilt_outlined,
                color: DSColors.black,
                size: 20,
              ),
            ),
          ],
        ),
      );
    }
    return Container();
  }

  ///  分类tab
  Widget getGoods() {
    if (type != null) {
      List<Widget> list = type!.typeList.asMap().keys.map((index) {
        return Obx(() {
          return DSTagTheme(
              data: DSTagThemeData(
                color: classIndex.value == index
                    ? DSColors.primaryColor
                    : DSColors.black26,
                titleStyle: TextStyle(
                    color: classIndex.value == index
                        ? DSColors.white
                        : DSColors.black,
                    fontSize: 12),
              ),
              child: DSTag(
                click: () {
                  classIndex(index);
                  if (onChangedTab != null) {
                    onChangedTab!(classIndex.value);
                  }
                },
                title: type!.typeList[index].name ?? "",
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
                print("a");
              },
              child: Icon(
                Icons.view_quilt_outlined,
                color: DSColors.black,
                size: 20,
              ),
            ),
          ],
        ),
      );
    }
    return Container();
  }
}
