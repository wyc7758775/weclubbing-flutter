import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

@GetXRouteGetPage(
    name: UserPageKeys.incomeExpensesRecords, binding: ProfitBinding)

/// 收支记录
// ignore: must_be_immutable
class IncomeExpensesRecords extends GetView<ProfitController> {
  ///
  IncomeExpensesRecords({Key? key}) : super(key: key);

  /// 刷新控制器
  final listController = DSListController<UnExamineInfoList>();

  /// 类型索引
  final typeIndex = 0.obs;

  /// 二级类型索引
  final secondTypeIndex = 0.obs;

  /// 总收入
  final totalIncome = 0.obs;

  /// 总支出
  final totalExpend = 0.obs;

  /// 数据表
  final dataList = <UnExamineInfoList>[].obs;

  /// 交易类型
  final typeList = <Map<String, Object>>[
    {"title": "全部交易"},
    {
      "title": "打赏",
      "children": [
        {"title": "全部"},
        {"title": "收到的打赏"},
        {"title": "给TA打赏"}
      ]
    },
    {"title": "商品购买"},
    {"title": "商品售卖"},
    {
      "title": "提成分润",
      "children": [
        {"title": "全部"},
        {"title": "全民赚佣"},
        {"title": "合伙人提成"},
        {"title": "推广收益"}
      ]
    },
    {"title": "售后退款"},
  ];

  /// 起始日期
  final startTime = "".obs;

  /// 结束日期
  final endTime = "".obs;

  /*
  /// 刷新
  Future<bool> refresh() async {
    await getData(isRefresh: true);

    easyRefreshController!.finishLoad(noMore: false);

    return true;
  }

  /// 获取数据
  Future<void> getData({bool isRefresh = false}) async {
    Future.delayed(Duration.zero, () {
      if (isRefresh) {
        pageIndex = 1;
        controller
            .getIncomeExpensesRecordsSum(
          type: typeIndex.value,
          second: secondTypeIndex.value,
          startTime: startTime.value,
          endTime: endTime.value,
        )
            .then((value) {
          if (value.containsKey("income")) {
            totalIncome.value = value["income"] as int;
            totalExpend.value = value["pay"] as int;
          } else {
            totalIncome.value = 0;
            totalExpend.value = 0;
          }
        });
        easyRefreshController!.finishLoad(noMore: false);
      } else {
        pageIndex++;
      }
      controller
          .getIncomeExpensesRecords(
        type: typeIndex.value,
        second: secondTypeIndex.value,
        pageIndex: pageIndex,
        startTime: startTime.value,
        endTime: endTime.value,
      )
          .then((value) {
        if (pageIndex == 1) {
          dataList.clear();
        }
        dataList.addAll(value.xList);
        if (value.count == dataList.length) {
          easyRefreshController!.finishLoad(noMore: true);
        }
      });
    });
  }

   */

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "收支记录",
        backgroundColor: DSColors.white,
        body: Column(
          children: [
            getDropDownMenu(),
            getSecond(),
            getDateTime(),
            getRecords(),
          ],
        ));
  }

  /// 下拉菜单
  Widget getDropDownMenu() {
    return DSDropdownMenuTheme.merge(
      data: DSDropdownMenuThemeData(
          dropdownMenuBackgroundColor: Colors.transparent),
      child: DSDropdownMenuButton(
        dropdownMenuBuilder:
            (BuildContext context, Future<void> Function() action) {
          return Container(
            height: 170,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(12),
                  bottomLeft: Radius.circular(12)),
              color: DSColors.white,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DSText(
                  data: "选择交易类型",
                  style: TextStyle(fontSize: 14, color: DSColors.black3),
                ),
                const SizedBox(
                  height: 20,
                ),
                Obx(() {
                  return Wrap(
                    spacing: 20,
                    runSpacing: 25,
                    children: typeList.asMap().keys.map((index) {
                      return DSTagTheme(
                        data: DSTagThemeData(
                            minWidth: 80,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            color: typeIndex.value == index
                                ? DSColors.primaryColor.withOpacity(0.2)
                                : DSColors.color_EE,
                            titleStyle: TextStyle(
                                fontSize: 12,
                                color: typeIndex.value == index
                                    ? DSColors.primaryColor
                                    : DSColors.black9)),
                        child: DSTag(
                          title: typeList[index]["title"]!.toString(),
                          click: () {
                            typeIndex(index);
                            secondTypeIndex(0);
                            action();
                            // getData(isRefresh: true);
                            listController.callRefresh();
                          },
                        ),
                      );
                    }).toList(),
                  );
                })
              ],
            ),
          );
        },
        activeBuilder: (BuildContext context, DSOverlayFutureFunc action) {
          return DSTouchable(
            onPress: action,
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_EE)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Obx(() {
                    return Container(
                      constraints: const BoxConstraints(
                        minWidth: 65,
                      ),
                      child: DSText(
                        data: typeList[typeIndex.value]["title"].toString(),
                        style: TextStyle(
                            color: DSColors.primaryColor, fontSize: 14),
                      ),
                    );
                  }),
                  Icon(
                    Icons.keyboard_arrow_up,
                    size: 20,
                    color: DSColors.primaryColor,
                  ),
                ],
              ),
            ),
          );
        },
        builder: (BuildContext context, Future<void> Function() action) {
          return DSTouchable(
            onPress: action,
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_EE)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Obx(() {
                    return Container(
                      constraints: const BoxConstraints(
                        minWidth: 65,
                      ),
                      child: DSText(
                        data: typeList[typeIndex.value]["title"].toString(),
                        style: TextStyle(
                            color: DSColors.primaryColor, fontSize: 14),
                      ),
                    );
                  }),
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: DSColors.primaryColor,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// 二级筛选
  Widget getSecond() {
    return Obx(() {
      if (typeList[typeIndex.value]["children"] == null) {
        return Container();
      }
      final List temp = typeList[typeIndex.value]["children"]! as List;
      return Container(
        height: 60,
        color: DSColors.color_EE,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: temp.asMap().keys.map((index) {
            return DSTouchable(
                onPress: () {
                  secondTypeIndex(index);
                  // getData(isRefresh: true);
                  listController.callRefresh();
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  margin: const EdgeInsets.only(right: 16),
                  constraints: const BoxConstraints(
                    minWidth: 50,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                    color: secondTypeIndex.value == index
                        ? DSColors.primaryColor.withOpacity(0.2)
                        : DSColors.color_EE,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DSText(
                        data: temp[index]["title"]!.toString(),
                        style: TextStyle(
                            color: secondTypeIndex.value == index
                                ? DSColors.primaryColor
                                : DSColors.black9),
                      ),
                    ],
                  ),
                ));
          }).toList(),
        ),
      );
    });
  }

  /// 时间筛选
  Widget getDateTime() {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: DSColors.color_EE)),
      ),
      child: Row(
        children: [
          Container(
            constraints: const BoxConstraints(
              minWidth: 65,
            ),
            child: Obx(() {
              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSTouchable(
                    onPress: () {
                      final DateTime? maxDate = endTime.value.isEmpty
                          ? null
                          : DateTime.parse(endTime.value)
                              .add(const Duration(days: 1));
                      DSDatetimePicker.show(
                          type: DSDatetimePickerType.date,
                          maxDate: maxDate?.add(const Duration(
                              hours: 23, minutes: 59, seconds: 59)),
                          onConfirm: (value) {
                            startTime(value.format(format: "yyyy-MM-dd"));
                            // getData(isRefresh: true);
                            listController.callRefresh();
                          });
                    },
                    child: DSText(
                      data: startTime.value.isEmpty ? "起始日期" : startTime.value,
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    ),
                  ),
                  DSTouchable(
                    onPress: () {
                      final DateTime? minDate = startTime.value.isEmpty
                          ? null
                          : DateTime.parse(startTime.value);
                      DSDatetimePicker.show(
                          type: DSDatetimePickerType.date,
                          minDate: minDate,
                          onConfirm: (value) {
                            endTime(value.format(format: "yyyy-MM-dd"));
                            // getData(isRefresh: true);
                            listController.callRefresh();
                          });
                    },
                    child: DSText(
                      data: endTime.value.isEmpty ? "结束日期" : endTime.value,
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    ),
                  ),
                ],
              );
            }),
          ),
          Icon(
            Icons.keyboard_arrow_down,
            size: 20,
            color: DSColors.black9,
          ),
          Expanded(
            child: Obx(() {
              return DSText(
                data:
                    "收入￥${Util.getPriceInFen2yuan(totalIncome.toString())}支出￥${Util.getPriceInFen2yuan(totalExpend.toString())}",
                style: TextStyle(fontSize: 12, color: DSColors.black9),
                textAlign: TextAlign.end,
              );
            }),
          )
        ],
      ),
    );
  }

  /// 数据列表
  Widget getRecords() {
    return Expanded(
      child: DSList<UnExamineInfoList>.list(
        listController: listController,
        requestNetworkData: (int page) async {
          if (page == 1) {
            controller
                .getIncomeExpensesRecordsSum(
              type: typeIndex.value,
              second: secondTypeIndex.value,
              startTime: startTime.value,
              endTime: endTime.value,
            )
                .then((value) {
              if (value.containsKey("income")) {
                totalIncome.value = value["income"] as int;
                totalExpend.value = value["pay"] as int;
              } else {
                totalIncome.value = 0;
                totalExpend.value = 0;
              }
            });
          }

          final result = await controller.getIncomeExpensesRecords(
            type: typeIndex.value,
            second: secondTypeIndex.value,
            pageIndex: page,
            startTime: startTime.value,
            endTime: endTime.value,
          );

          if (page == 1) {
            dataList.clear();
          }

          dataList.addAll(result.xList ?? []);

          return DSListRequestNetworkResult<UnExamineInfoList>(
            noMore: dataList.length >= (result.count ?? 0),
            data: dataList,
          );
        },
        itemBuilder: (UnExamineInfoList? item, int index) {
          final item = dataList[index];
          final temp = Commons.getGoodsImg(item.picture);
          final image = temp.isNotEmpty ? temp[0].toString() : "";
          return DSTouchable(
            onPress: () {
              toDetails();
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: DSColors.white,
                border: Border(bottom: BorderSide(color: DSColors.color_EE)),
              ),
              height: 85,
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                    // child: Image.network(
                    //   image,
                    //   width: 40,
                    //   height: 40,
                    //   fit: BoxFit.cover,
                    // ),
                    child: DSImage.network(
                      image,
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: DSText(
                                data: item.title,
                                style: TextStyle(
                                    color: DSColors.black3, fontSize: 14),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            DSText(
                              data: "￥${item.amountYuan}",
                              style: TextStyle(
                                  fontSize: 16, color: DSColors.color_d60048),
                            )
                          ],
                        ),
                        DSText(
                          data: item.type,
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 12),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: DSText(
                                data: DateTime.fromMicrosecondsSinceEpoch(
                                        item.createdTime ?? 0)
                                    .format(format: "yyyy-MM-dd HH:mm:ss"),
                                style: TextStyle(
                                    color: DSColors.black9, fontSize: 12),
                              ),
                            ),
                            DSText(
                              data: item.statusName,
                              style: TextStyle(
                                  fontSize: 12, color: DSColors.color_FF3B30),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  /*
  Widget getRecords() {
    return Obx(() {
      return Expanded(
        child: EasyRefresh(
            onLoad: getData,
            onRefresh: refresh,
            controller: easyRefreshController,
            child: ListView.builder(
              itemCount: dataList.length,
              itemBuilder: (BuildContext context, int index) {
                final item = dataList[index];
                final temp = Commons.getGoodsImg(item.picture);
                final image = temp.isNotEmpty ? temp[0].toString() : "";
                return DSTouchable(
                  onPress: () {
                    toDetails();
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: DSColors.white,
                      border:
                          Border(bottom: BorderSide(color: DSColors.color_EE)),
                    ),
                    height: 85,
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20)),
                          // child: Image.network(
                          //   image,
                          //   width: 40,
                          //   height: 40,
                          //   fit: BoxFit.cover,
                          // ),
                          child: DSImage.network(
                            image,
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: DSText(
                                      data: item.title,
                                      style: TextStyle(
                                          color: DSColors.black3, fontSize: 14),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  DSText(
                                    data: "￥${item.amountYuan}",
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: DSColors.color_d60048),
                                  )
                                ],
                              ),
                              DSText(
                                data: item.type,
                                style: TextStyle(
                                    color: DSColors.black9, fontSize: 12),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: DSText(
                                      data: DateTime.fromMicrosecondsSinceEpoch(
                                              item.createdTime)
                                          .format(
                                              format: "yyyy-MM-dd HH:mm:ss"),
                                      style: TextStyle(
                                          color: DSColors.black9, fontSize: 12),
                                    ),
                                  ),
                                  DSText(
                                    data: item.statusName,
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: DSColors.color_FF3B30),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )),
      );
    });
  }

   */

  /// 详情
  void toDetails() {
    Get.toNamed<dynamic>(UserPageKeys.settlementWithdrawalDetails);
  }
}
