import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:get/get.dart';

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

  /// 页码
  int pageIndex = 1;

  /// 刷新
  Future<bool> refresh() async {
    await getData();
    return true;
  }

  /// 获取数据
  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      pageIndex = 1;
    } else {
      pageIndex++;
    }
    controller.getWithdrawalRecords(
        startTime: startTime.value,
        endTime: endTime.value,
        pageIndex: pageIndex);
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      appBarColor: DSColors.white,
      titleStyle: TextStyle(color: DSColors.black),
      titleLabel: "提现记录",
      leadingColor: DSColors.black,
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
                Container(
                  color: DSColors.color_E5,
                  height: 45,
                  constraints: BoxConstraints(
                      minWidth: MediaQuery.of(context).size.width / 2),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      DSTouchable(
                        onPress: () {
                          showDatePicker(0);
                        },
                        child: Obx(() {
                          return DSText(
                            data: startTime.value.isEmpty
                                ? "起始日期"
                                : startTime.value,
                            style:
                                TextStyle(fontSize: 14, color: DSColors.black3),
                          );
                        }),
                      ),
                      const SizedBox(width: 6),
                      DSText(
                        data: "至",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      ),
                      const SizedBox(width: 6),
                      DSTouchable(
                        onPress: () {
                          showDatePicker(1);
                        },
                        child: Obx(() {
                          return DSText(
                            data:
                                endTime.value.isEmpty ? "结束日期" : endTime.value,
                            style:
                                TextStyle(fontSize: 14, color: DSColors.black3),
                          );
                        }),
                      ),
                      const SizedBox(width: 12),
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 25,
                        color: DSColors.black3,
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        DSText(
                          data: "共计￥800.00",
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
              child: EasyRefresh(
            onRefresh: refresh,
            onLoad: getData,
            controller: easyRefreshController,
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (BuildContext context, int index) {
                return const WithdrawalItem();
              },
            ),
          ))
        ],
      ),
    );
  }

  /// 弹窗选日期
  void showDatePicker(int type) {
    final DateTime? maxDate =
        endTime.value.isEmpty ? null : DateTime.parse(endTime.value);
    final DateTime? minDate =
        startTime.value.isEmpty ? null : DateTime.parse(startTime.value);

    DSDatetimePicker.show(
        type: DSDatetimePickerType.date,
        maxDate: type == 0 ? maxDate : null,
        minDate: type == 1 ? minDate : null,
        onConfirm: (value) {
          if (type == 0) {
            startTime(value.format(format: "yyyy-MM-dd"));
          } else {
            endTime(value.format(format: "yyyy-MM-dd"));
          }
          getData(isRefresh: true);
        });
  }
}

/// 提现Item
class WithdrawalItem extends StatelessWidget {
  ///
  const WithdrawalItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: DSColors.color_E5))),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(20)),
            child: Image.network(
              CardCommon.squareImage,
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
                          data: "广西农信",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 14),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  DSText(
                    data: "2021年03月22日 16:00:00",
                    style: TextStyle(color: DSColors.black9, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          DSText(
            data: "￥800.00",
            style: TextStyle(fontSize: 14, color: DSColors.black3),
          ),
        ],
      ),
    );
  }
}
