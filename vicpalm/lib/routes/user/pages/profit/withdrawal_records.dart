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
          Container(
            decoration: BoxDecoration(
              border: Border(
                  top: BorderSide(color: DSColors.color_E5),
                  bottom: BorderSide(color: DSColors.color_E5)),
            ),
            child: Row(
              children: [
                DSTouchable(
                  onPress: () {
                    showDatePicker();
                  },
                  child: Container(
                    color: DSColors.color_E5,
                    height: 45,
                    constraints: BoxConstraints(
                        minWidth: MediaQuery.of(context).size.width / 2),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        Obx(() {
                          return Text(
                            startTime.value.isEmpty ? "起始日期" : startTime.value,
                            style:
                                TextStyle(fontSize: 14, color: DSColors.black3),
                          );
                        }),
                        const SizedBox(width: 6),
                        Text(
                          "至",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 14),
                        ),
                        const SizedBox(width: 6),
                        Obx(() {
                          return Text(
                            endTime.value.isEmpty ? "结束日期" : endTime.value,
                            style:
                                TextStyle(fontSize: 14, color: DSColors.black3),
                          );
                        }),
                        const SizedBox(width: 12),
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 25,
                          color: DSColors.black3,
                        )
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Obx(() {
                          return DSText(
                            data:
                                "共计￥${Util.getPriceInFen2yuan(controller.withdrawalSum)}",
                            style:
                                TextStyle(color: DSColors.black9, fontSize: 12),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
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

                dataList.addAll(result.xList ?? []);

                return DSListRequestNetworkResult<BillOutsResponseList>(
                  noMore: dataList.length >= (result.count ?? 0),
                  data: dataList,
                );
              },
              itemBuilder: (BillOutsResponseList item, int index) {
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
                    money: Util.getPriceInFen2yuan(item.realAmount.toString()),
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
  void toDetails(int index) {
    Get.toNamed<dynamic>(UserPageKeys.settlementWithdrawalDetails);
  }
}

/// 提现Item
class WithdrawalItem extends StatelessWidget {
  ///
  const WithdrawalItem(
      {Key? key,
      required this.image,
      required this.title,
      required this.date,
      required this.money})
      : super(key: key);

  /// 图片
  final String image;

  /// 标题
  final String title;

  /// 日期
  final String date;

  /// 金额
  final String money;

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
                    ],
                  ),
                  Text(
                    date,
                    style: TextStyle(color: DSColors.black9, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          DSText(
            data: "￥$money",
            style: TextStyle(fontSize: 14, color: DSColors.black3),
          ),
        ],
      ),
    );
  }
}
