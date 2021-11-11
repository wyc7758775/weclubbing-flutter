import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bill_outs_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:get/get.dart';
// import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 提现记录
@GetXRouteGetPage(name: UserPageKeys.withdrawalRecords, binding: ProfitBinding)
// ignore: must_be_immutable
class WithdrawalRecords extends GetView<ProfitController> {
  ///
  WithdrawalRecords({Key? key}) : super(key: key);

  ///
  final easyRefreshController = EasyRefreshController();

  /// 起始日期
  final startTime = "".obs;

  /// 结束日期
  final endTime = "".obs;

  /// 数据
  final dataList = <BillOutsResponseList>[].obs;

  /// 列表控制器
  final listController = DSListController<BillOutsResponseList>();

  /*
  /// 页码
  int pageIndex = 1;

  /// 刷新
  Future<bool> refresh() async {
    await getData(isRefresh: true);
    return true;
  }

  /// 获取数据
  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      pageIndex = 1;
      controller.getWithdrawalSum();
    } else {
      pageIndex++;
    }
    controller
        .getWithdrawalRecords(
            startTime: startTime.value.isEmpty ? null : startTime.value,
            endTime: endTime.value.isEmpty ? null : endTime.value,
            pageIndex: pageIndex)
        .then((value) {
      if (pageIndex == 1) {
        dataList.clear();
        easyRefreshController.finishLoad(noMore: false);
      }
      dataList.addAll(value.xList ?? []);

      if (value.count == dataList.length) {
        easyRefreshController.finishLoad(noMore: true);
      }
    });
  }

   */

  @override
  Widget build(BuildContext context) {
    /*
    if (dataList.isEmpty) {
      Future.delayed(Duration.zero, () {
        getData(isRefresh: true);
      });
    }

     */
    return PageWidget(
      titleLabel: "提现记录",
      body: Column(
        children: [
          getDateTime(),
          Expanded(
            child: DSList<BillOutsResponseList>.list(
              listController: listController,
              requestNetworkData: (int pageIndex) async {
                if (pageIndex == 1) {
                  dataList.clear();
                  controller.getWithdrawalSum();
                }
                final result = await controller.getWithdrawalRecords(
                    startTime: startTime.value.isEmpty ? null : startTime.value,
                    endTime: endTime.value.isEmpty ? null : endTime.value,
                    pageIndex: pageIndex);

                // dataList.addAll(result.xList ?? []);

                return DSListRequestNetworkResult<BillOutsResponseList>(
                  noMore: result.xList == null || (result.xList ?? []).isEmpty,
                  data: result.xList,
                );
              },
              itemBuilder: (BillOutsResponseList item, int index) {
                // final item = dataList[index];
                return DSTouchable(
                  onPress: () {
                    /// 2021-11-8 小梁说提现的状态，就是交易成功，交易类型就必定是提现
                    final data = {
                      "appTitle": "提现记录详情",
                      "image": "assets/images/wallet/wallet_yinhangka.png",
                      "title": "钱包提现",
                      "money": "￥${Util.getPriceInFen2yuan(
                        item.realAmount.toString(),
                      )}",
                      "subTitle": "",
                      "data": [
                        {"key": "提现银行", "value": item.bank},
                        {"key": "当前状态", "value": "交易成功"},
                        {"key": "交易类型", "value": "提现"},
                        {
                          "key": "提现日期",
                          "value": DateTime.fromMicrosecondsSinceEpoch(
                                  item.createdTime ?? 0)
                              .format(format: "yyyy-MM-dd HH:mm:ss")
                        },
                        {"key": "交易单号", "value": item.code},
                        {"key": "备注", "value": item.statusName},
                      ]
                    };
                    toDetails(data);
                  },
                  child: WithdrawalItem(
                    date: DateTime.fromMicrosecondsSinceEpoch(
                            item.createdTime ?? 0)
                        .format(format: "yyyy-MM-dd HH:mm:ss"),
                    image: item.bankName ?? "",
                    title: item.bank ?? "",
                    money: Util.getPriceInFen2yuan(
                      item.realAmount.toString(),
                    ),
                    statusName: item.statusName ?? "",
                  ),
                );
              },
            ),
            /*
            child: Obx(() {
              return EasyRefresh(
                onRefresh: refresh,
                onLoad: getData,
                controller: easyRefreshController,
                child: ListView.builder(
                  itemCount: dataList.length,
                  itemBuilder: (BuildContext context, int index) {
                    final item = dataList[index];
                    return DSTouchable(
                      onPress: () {
                        toDetails(index);
                      },
                      child: WithdrawalItem(
                        date: DateTime.fromMicrosecondsSinceEpoch(
                                item.createdTime ?? 0)
                            .format(format: "yyyy-MM-dd HH:mm:ss"),
                        image: item.bankName ?? "",
                        title: item.bank ?? "",
                        money:
                            Util.getPriceInFen2yuan(item.realAmount.toString()),
                      ),
                    );
                  },
                ),
              );
            }),

             */
          )
        ],
      ),
    );
  }

  ///
  Widget getDateTime() {
    return Container(
      height: 58,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: DSColors.color_F2)),
        color: DSColors.white,
      ),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            child: Obx(() {
              return DSTouchable(
                onPress: () {
                  DSDatetimePicker.show(
                      type: DSDatetimePickerType.date,
                      maxDate: DateTime.now().add(const Duration(
                        hours: 23,
                      )),
                      defaultDate: startTime.value.isEmpty
                          ? DateTime.now().add(const Duration(
                              days: -1,
                            ))
                          : DateTime.parse(startTime.value),
                      onConfirm: (value) {
                        final start = value.format(format: "yyyy-MM-dd");

                        DSDatetimePicker.show(
                            type: DSDatetimePickerType.date,
                            minDate: DateTime.parse(start),
                            defaultDate: DateTime.parse(start)
                                .add(const Duration(days: 1)),
                            onConfirm: (value) {
                              final end = value.format(format: "yyyy-MM-dd");

                              startTime(start);
                              endTime(end);

                              listController.callRefresh();
                            });
                      });
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      startTime.value.isEmpty ? "起始日期" : startTime.value,
                      style: TextStyle(color: DSColors.black3, fontSize: 11),
                    ),
                    Text(
                      endTime.value.isEmpty ? "结束日期" : endTime.value,
                      style: TextStyle(color: DSColors.black3, fontSize: 11),
                    ),
                  ],
                ),
              );
            }),
          ),
          Icon(
            Icons.keyboard_arrow_down,
            size: 20,
            color: DSColors.black6,
          ),
          Expanded(
            child: Obx(() {
              return Text(
                "共计￥${Util.getPriceInFen2yuan(controller.withdrawalSum)}",
                style: TextStyle(fontSize: 12, color: DSColors.black6),
                textAlign: TextAlign.end,
              );
            }),
          )
        ],
      ),
    );
  }

  /// 弹窗选日期
  void showDatePicker() {
    DSDatetimePicker.show(
        type: DSDatetimePickerType.date,
        maxDate: DateTime.now().add(const Duration(
          hours: 23,
        )),
        defaultDate: startTime.value.isEmpty
            ? DateTime.now().add(const Duration(
                days: -1,
              ))
            : DateTime.parse(startTime.value),
        onConfirm: (value) {
          final start = value.format(format: "yyyy-MM-dd");

          DSDatetimePicker.show(
              type: DSDatetimePickerType.date,
              minDate: DateTime.parse(start),
              defaultDate: DateTime.parse(start).add(const Duration(days: 1)),
              onConfirm: (value) {
                final end = value.format(format: "yyyy-MM-dd");

                startTime(start);
                endTime(end);

                listController.callRefresh();
              });
        });

    /*
    final DateTime? maxDate =
        endTime.value.isEmpty ? null : DateTime.parse(endTime.value);
    final DateTime? minDate =
        startTime.value.isEmpty ? null : DateTime.parse(startTime.value);

    DSDatetimePicker.show(
        type: DSDatetimePickerType.date,
        maxDate: type == 0 ? maxDate : null,
        minDate: type == 1 ? minDate : null,
        defaultDate: type == 0
            ? (startTime.value.isEmpty
                ? DateTime.now().add(const Duration(
                    days: -2,
                  ))
                : DateTime.parse(startTime.value))
            : (endTime.value.isEmpty
                ? DateTime.now().add(const Duration(
                    days: -1,
                  ))
                : DateTime.parse(endTime.value)),
        onConfirm: (value) {
          if (type == 0) {
            startTime(value.format(format: "yyyy-MM-dd"));
          } else {
            endTime(value.format(format: "yyyy-MM-dd"));
          }
          // getData(isRefresh: true);
          listController.callRefresh();
        });
    */
  }

  /// 详情
  void toDetails(Map data) {
    Get.toNamed<dynamic>(UserPageKeys.settlementWithdrawalDetails,
        arguments: data);
  }
}

/// 提现Item
class WithdrawalItem extends StatelessWidget {
  ///
  const WithdrawalItem({
    Key? key,
    required this.image,
    required this.title,
    required this.date,
    required this.money,
    required this.statusName,
  }) : super(key: key);

  /// 图片
  final String image;

  /// 标题
  final String title;

  /// 日期
  final String date;

  /// 金额
  final String money;

  /// 状态
  final String statusName;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          border: Border(
              bottom: BorderSide(width: 0.5, color: DSColors.borderColor))),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(20)),
            child: Image.asset(
              "assets/images/wallet/wallet_yinhangka.png",
              width: 40,
              height: 40,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 40,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: DSText(
                          data: title,
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 14),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        "￥$money",
                        style: TextStyle(fontSize: 14, color: DSColors.black3),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        date,
                        style: TextStyle(color: DSColors.black9, fontSize: 12),
                      ),
                      Text(
                        statusName,
                        style: TextStyle(fontSize: 12, color: DSColors.black3),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
