import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/user_pay_all_sum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 结算提现
@GetXRouteGetPage(name: UserPageKeys.settlement, binding: ProfitBinding)
// ignore: must_be_immutable
class SettlementWithdrawal extends GetView<ProfitController> {
  ///
  SettlementWithdrawal({Key? key}) : super(key: key);

  ///
  final easyRefreshController = EasyRefreshController();

  /// 提现金额
  final sum = UserPayAllSum().obs;

  /// 页码
  // int pageIndex = 1;

  /// 数据
  final dataList = <UnExamineInfoList>[].obs;

  /// 传入页面
  final mode = Get.arguments.toString();

  /*
  /// 刷新
  Future<bool> refresh() async {
    await getData(isRefresh: true);
    return true;
  }

  /// 获取数据
  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      pageIndex = 1;
      dataList.clear();
      controller.getUserPayAllSumForSettlement(mode: mode).then((value) {
        sum(value);
      });
    } else {
      pageIndex++;
    }
    controller
        .getSettlementByPage(pageIndex: pageIndex, type: mode)
        .then((value) {
      dataList.addAll(value.xList);
      if (dataList.length == value.count) {
        easyRefreshController.finishLoad(noMore: true);
      }
    });
  }

   */

  @override
  Widget build(BuildContext context) {
    /*
    if (this.context == null) {
      this.context = context;
      Future.delayed(Duration.zero, () {
        getData(isRefresh: true);
      });
    }

     */
    return PageWidget(
        titleLabel: "结算提现",
        backgroundColor: DSColors.white,
        action: [
          DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(UserPageKeys.withdrawalRecords);
              },
              child: Text(
                "提现记录",
                style: TextStyle(color: DSColors.black6, fontSize: 15),
              ))
        ],
        body: Column(
          children: [
            Expanded(
              child: DSList<UnExamineInfoList>.list(
                requestNetworkData: (int page) async {
                  if (page == 1) {
                    dataList.clear();
                    controller
                        .getUserPayAllSumForSettlement(mode: mode)
                        .then((value) {
                      sum(value);
                    });
                  }

                  final result = await controller.getSettlementByPage(
                      pageIndex: page, type: mode);

                  dataList.addAll(result.xList ?? []);

                  return DSListRequestNetworkResult<UnExamineInfoList>(
                    noMore: dataList.length >= (result.count ?? 0),
                    data: dataList,
                  );
                },
                itemBuilder: (UnExamineInfoList item, int index) {
                  return SettlementItem(
                    info: item,
                  );
                },
              ),
              /*
              child: Obx(() {
                return EasyRefresh(
                  onLoad: getData,
                  onRefresh: refresh,
                  controller: easyRefreshController,
                  child: ListView.builder(
                    itemCount: dataList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return SettlementItem(
                        info: dataList[index],
                      );
                    },
                  ),
                );
              }),

               */
            ),
            getSettlement(context),
          ],
        ));
  }

  /// 操作
  Widget getSettlement(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          bottom: MediaQueryData.fromWindow(window).padding.bottom == 0
              ? 12
              : MediaQueryData.fromWindow(window).padding.bottom,
          left: 12,
          right: 12,
          top: 5),
      child: Row(
        children: [
          Expanded(
            child: Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "总计:￥${Util.getPriceInFen2yuan((sum.value.totalAmount ?? 0).toString())}",
                    style: TextStyle(color: DSColors.black6, fontSize: 12),
                  ),
                  Row(
                    children: [
                      Text(
                        "本次可提现:",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      ),
                      Text(
                        "￥${Util.getPriceInFen2yuan((sum.value.packageAmount ?? 0).toString())}",
                        style: TextStyle(
                            color: DSColors.color_FF3B30, fontSize: 14),
                      ),
                    ],
                  )
                ],
              );
            }),
          ),
          DSTouchable(
            onPress: toWithdrawal,
            child: Container(
              width: 120,
              height: 44,
              decoration: BoxDecoration(
                color: DSColors.primaryColor,
                borderRadius: const BorderRadius.all(
                  Radius.circular(22),
                ),
              ),
              child: Center(
                child: Text(
                  "结算提现",
                  style: TextStyle(color: DSColors.white, fontSize: 14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 提现
  void toWithdrawal() {
    if (sum.value.packageAmount != null) {
      if ((sum.value.packageAmount ?? 0) > 500) {
        var type = "user";
        if (mode == "merchant" &&
            Get.find<PromoteController>()
                    .certification
                    .licenseCertification
                    ?.status ==
                2) {
          type = "merchant";
        }

        if (type == "user" && !(sum.value.idCardOk ?? false)) {
          DSToast.show(text: "身份认证未通过，当前提现金额需要认证身份证");
          return;
        }
        Get.toNamed<dynamic>(UserPageKeys.withdrawal, arguments: type);
      } else {
        DSToast.show(text: "提现金额不小于5元");
      }
    } else {
      DSToast.show(text: "没有可提现订单！");
    }
  }
}

///
class SettlementItem extends StatelessWidget {
  ///
  const SettlementItem({Key? key, required this.info}) : super(key: key);

  ///
  final UnExamineInfoList info;

  @override
  Widget build(BuildContext context) {
    String image = "";
    if (info.picture.toString().startsWith("http")) {
      image = info.picture.toString();
    } else if (info.picture.toString().contains("illustration")) {
      final images = Commons.getGoodsImg(info.picture);
      if (images.isNotEmpty) {
        image = images[0].toString();
      }
    } else if (info.picture.toString().startsWith("/")) {
      final count = Env().data.apiBaseUrl.lastIndexOf("/");
      final url = Env().data.apiBaseUrl.substring(0, count);

      image = url + info.picture.toString();
    }
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
          border: Border(
              bottom: BorderSide(width: 0.5, color: DSColors.borderColor))),
      child: Row(
        children: [
          image.isEmpty
              ? Image.asset(
                  "assets/images/wallet/wallet_gift.png",
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                )
              : DSImage.network(
                  image,
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        info.summary ?? "",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      "￥${info.amountYuan}",
                      style: TextStyle(fontSize: 14, color: DSColors.black3),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      DateTime.fromMillisecondsSinceEpoch(info.createdTime ?? 0)
                          .format(format: "yyyy-MM-dd HH-mm-ss"),
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
                    Text(
                      info.statusName ?? "",
                      style: TextStyle(
                          fontSize: 12,
                          color: (info.status == 3 || info.status == 4)
                              ? DSColors.black6
                              : DSColors.color_FF3B30),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
