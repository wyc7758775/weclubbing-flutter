import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bill_outs_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 结算提现
@GetXRouteGetPage(name: UserPageKeys.settlement, binding: ProfitBinding)
// ignore: must_be_immutable
class SettlementWithdrawal extends GetView<ProfitController> {
  ///
  SettlementWithdrawal({Key? key}) : super(key: key);

  ///
  late BuildContext context;

  ///
  final easyRefreshController = EasyRefreshController();

  /// 页码
  int pageIndex = 1;

  /// 数据
  final dataList = <BillOutsResponseList>[].obs;

  /// 刷新
  Future<bool> refresh() async {
    await getData();
    return true;
  }

  /// 获取数据
  Future<void> getData() async {
    controller.getWithdrawalRecords(pageIndex: pageIndex);
  }

  @override
  Widget build(BuildContext context) {
    this.context = context;
    return PageWidget(
        leadingColor: DSColors.black,
        titleLabel: "结算提现",
        appBarColor: DSColors.white,
        backgroundColor: DSColors.white,
        titleStyle: TextStyle(color: DSColors.black),
        action: [
          DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(UserPageKeys.withdrawalRecords);
              },
              child: DSText(
                data: "提现记录",
                style: TextStyle(color: DSColors.black9, fontSize: 12),
              ))
        ],
        body: Column(
          children: [
            Expanded(
              child: EasyRefresh(
                onLoad: getData,
                onRefresh: refresh,
                controller: easyRefreshController,
                child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (BuildContext context, int index) {
                    return const SettlementItem();
                  },
                ),
              ),
            ),
            getSettlement(),
          ],
        ));
  }

  /// 操作
  Widget getSettlement() {
    return Container(
      color: DSColors.white,
      padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).padding.bottom,
          left: 12,
          right: 12,
          top: 5),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSText(
                  data: "总计:￥10000.00",
                  style: TextStyle(color: DSColors.black9, fontSize: 10),
                ),
                Row(
                  children: [
                    DSText(
                      data: "本次可提现:",
                      style: TextStyle(color: DSColors.black6, fontSize: 10),
                    ),
                    DSText(
                      data: "￥10000.00",
                      style:
                          TextStyle(color: DSColors.color_FF3B30, fontSize: 10),
                    ),
                  ],
                )
              ],
            ),
          ),
          DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(UserPageKeys.withdrawal);
            },
            child: Container(
              width: 75,
              height: 35,
              decoration: BoxDecoration(
                color: DSColors.primaryColor,
                borderRadius: const BorderRadius.all(
                  Radius.circular(17.5),
                ),
              ),
              child: Center(
                child: DSText(
                  data: "结算提现",
                  style: TextStyle(color: DSColors.white, fontSize: 14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

///
class SettlementItem extends StatelessWidget {
  ///
  const SettlementItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: DSColors.color_E5))),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(15)),
            child: Image.network(
              CardCommon.squareImage,
              width: 30,
              height: 30,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: DSText(
                        data: "广西农信",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    DSText(
                      data: "￥800.00",
                      style: TextStyle(fontSize: 18, color: DSColors.black3),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "2021年03月22日 16:00:00",
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
                    DSText(
                      data: "待结算",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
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
