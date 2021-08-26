import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_arrival_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 未审核/未到账金额
@GetXRouteGetPage(name: UserPageKeys.unExamineUnArrival, binding: ProfitBinding)
// ignore: must_be_immutable
class UnExamineUnArrival extends GetView<ProfitController> {
  ///
  UnExamineUnArrival({Key? key}) : super(key: key);

  /// 0，未审核，1未到账
  final type = Get.arguments as int;

  /// 页码
  int pageIndex = 1;

  /// 未审核数据
  final _unExamineData = UnExamineInfo().obs;

  /// 未审核数据
  UnExamineInfo get unExamineData => _unExamineData.value;

  /// 未审核数据
  set unExamineData(UnExamineInfo val) {
    _unExamineData(val);
  }

  /// 未到账数据
  final _unArrivalInfo = <UnArrivalInfo>[].obs;

  /// 未到账数据
  List<UnArrivalInfo> get unArrivalInfo => _unArrivalInfo;

  /// 未到账数据
  set unArrivalInfo(List<UnArrivalInfo> val) {
    _unArrivalInfo(val);
  }

  /// 刷新
  Future<bool> refresh() async {
    await getData(isRefresh: true);
    if (type == 0) {
      return unExamineData.nextDisable;
    } else {
      _unArrivalInfo(await controller.getUnArrivalData(pageIndex));
    }
    return true;
  }

  /// 读数据
  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      pageIndex = 1;
    } else {
      pageIndex++;
    }
    if (type == 0) {
      _unExamineData(await controller.getUnExamineData(pageIndex));
    } else {
      _unArrivalInfo(await controller.getUnArrivalData(pageIndex));
    }
  }

  @override
  Widget build(BuildContext context) {
    getData(isRefresh: true);
    return PageWidget(
      titleStyle: TextStyle(color: DSColors.black),
      leadingColor: DSColors.black,
      appBarColor: DSColors.white,
      titleLabel: type == 0 ? "未审核金额" : "未到账金额",
      body: _getBody(context, type),
    );
  }

  Widget _getBody(BuildContext context, int type) {
    if (type == 0) {
      return SafeArea(
        child: EasyRefresh(
            onRefresh: refresh,
            onLoad: getData,
            child: Obx(() {
              if (_unExamineData.value.count != null) {
                return SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: ListView.builder(
                    itemCount: _unExamineData.value.xList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Column(
                        children: [
                          Container(
                            height: 80,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: DSColors.white,
                            ),
                            child: IntrinsicHeight(
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(20)),
                                    child: Image.network(
                                      _unExamineData.value.xList[index].memo ==
                                              '红包收益'
                                          ? _unExamineData
                                              .value.xList[index].picture
                                          : Commons.getGoodsImg(_unExamineData
                                              .value
                                              .xList[index]
                                              .picture)[0] as String,
                                      width: 40,
                                      height: 40,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 12,
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            DSText(
                                              data: _unExamineData
                                                  .value.xList[index].summary,
                                              style: TextStyle(
                                                  color: DSColors.black3,
                                                  fontSize: 14),
                                            ),
                                            DSText(
                                              data:
                                                  "￥${_unExamineData.value.xList[index].amountYuan}",
                                              style: TextStyle(
                                                  color: DSColors.black,
                                                  fontSize: 18),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            DSText(
                                              data: DateTime
                                                      .fromMillisecondsSinceEpoch(
                                                          _unExamineData
                                                              .value
                                                              .xList[index]
                                                              .createdTime)
                                                  .format(
                                                      format: "yyyy年MM月dd日"),
                                              style: TextStyle(
                                                  color: DSColors.black9,
                                                  fontSize: 10),
                                            ),
                                            DSText(
                                              data: _unExamineData.value
                                                  .xList[index].statusName,
                                              style: TextStyle(
                                                  color: DSColors.blue,
                                                  fontSize: 12),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width - 24,
                            height: 0.5,
                            color: DSColors.black9,
                          ),
                        ],
                      );
                    },
                  ),
                );
              }
              return Container();
            })),
      );
    } else {
      return SafeArea(
        child: EasyRefresh(
            onRefresh: refresh,
            onLoad: getData,
            child: Obx(() {
              if (unArrivalInfo.isNotEmpty) {
                return SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: ListView.builder(
                    itemCount: unArrivalInfo.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Column(
                        children: [
                          Container(
                            height: 80,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: DSColors.white,
                            ),
                            child: IntrinsicHeight(
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(20)),
                                    child: Image.network(
                                      unArrivalInfo[index].productUrl,
                                      width: 40,
                                      height: 40,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 12,
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            DSText(
                                              data:
                                                  unArrivalInfo[index].summary,
                                              style: TextStyle(
                                                  color: DSColors.black3,
                                                  fontSize: 14),
                                            ),
                                            DSText(
                                              data:
                                                  "￥${Util.getPriceInFen2yuan(unArrivalInfo[index].amount.toString())}.00",
                                              style: TextStyle(
                                                  color: DSColors.black,
                                                  fontSize: 18),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            DSText(
                                              data: DateTime
                                                      .fromMillisecondsSinceEpoch(
                                                          unArrivalInfo[index]
                                                              .createdTime
                                                              .toInt())
                                                  .format(
                                                      format: "yyyy年MM月dd日"),
                                              style: TextStyle(
                                                  color: DSColors.black9,
                                                  fontSize: 10),
                                            ),
                                            DSText(
                                              data: unArrivalInfo[index].memo,
                                              style: TextStyle(
                                                  color: DSColors.blue,
                                                  fontSize: 12),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width - 24,
                            height: 0.5,
                            color: DSColors.black9,
                          ),
                        ],
                      );
                    },
                  ),
                );
              }
              return Container();
            })),
      );
    }
  }
}
