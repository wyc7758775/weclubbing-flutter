import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/profit/settlement_widthdrawal_details.dart';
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
    {
      "title": "红包",
      "children": [
        {"title": "全部"},
        {"title": "收到的红包"},
        {"title": "给TA的红包"}
      ]
    }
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
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "选择交易类型",
                  style: TextStyle(fontSize: 14, color: DSColors.black),
                ),
                const SizedBox(
                  height: 20,
                ),
                Obx(() {
                  return Wrap(
                    spacing: 16,
                    runSpacing: 20,
                    children: typeList.asMap().keys.map((index) {
                      return DSTagTheme(
                        data: DSTagThemeData(
                            minWidth: 72,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            color: typeIndex.value == index
                                ? DSColors.primaryColor.withOpacity(0.15)
                                : DSColors.color_F8,
                            titleStyle: TextStyle(
                                fontSize: 12,
                                color: typeIndex.value == index
                                    ? DSColors.primaryColor
                                    : DSColors.black6)),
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
              height: 41,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_EE)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Obx(() {
                    return Container(
                      margin: const EdgeInsets.only(right: 13),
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
              height: 41,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_EE)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Obx(() {
                    return Container(
                      margin: const EdgeInsets.only(right: 13),
                      child: Text(
                        typeList[typeIndex.value]["title"].toString(),
                        style: TextStyle(
                            color: DSColors.primaryColor, fontSize: 14),
                      ),
                    );
                  }),
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: DSColors.black3,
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
        height: 52,
        color: DSColors.color_F8,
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
                      const EdgeInsets.symmetric(horizontal: 21, vertical: 3.5),
                  margin: const EdgeInsets.only(right: 16),
                  constraints: const BoxConstraints(
                    minWidth: 50,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                    color: secondTypeIndex.value == index
                        ? DSColors.primaryColor.withOpacity(0.15)
                        : DSColors.color_F8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        temp[index]["title"]!.toString(),
                        style: TextStyle(
                            color: secondTypeIndex.value == index
                                ? DSColors.primaryColor
                                : DSColors.black3),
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
      height: 58,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: DSColors.color_F2)),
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
                "收入￥${Util.getPriceInFen2yuan(totalIncome.toString())}   支出￥${Util.getPriceInFen2yuan(totalExpend.toString())}",
                style: TextStyle(fontSize: 12, color: DSColors.black6),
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
            data: dataList, //dataList,
          );
        },
        itemBuilder: (UnExamineInfoList? item, int index) {
          // final item = dataList[index];
          String image = "";
          if ((item?.picture ?? "").toString().startsWith("http")) {
            image = item!.picture!;
          } else {
            final temp = Commons.getGoodsImg(item!.picture);
            image = temp.isNotEmpty ? temp[0].toString() : "";
          }
          return DSTouchable(
            onPress: () {
              toDetails(item);
            },
            child: Container(
              padding: const EdgeInsets.only(top: 12),
              margin: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border(
                    bottom:
                        BorderSide(width: 0.5, color: DSColors.borderColor)),
                color: DSColors.white,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: DSColors.color_F8,
                      ),
                      child: Center(
                        child: image.isEmpty
                            ? Image.asset(
                                "assets/images/wallet/wallet_gift.png",
                                width: 30,
                                height: 30,
                                fit: BoxFit.cover,
                              )
                            : DSImage.network(
                                image,
                                width: 38,
                                height: 38,
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.only(bottom: 11),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.summary ?? "",
                                  style: TextStyle(
                                      color: DSColors.black3, fontSize: 14),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                "${item.type == "type_pay" ? "-" : ""}￥${item.amountYuan}",
                                style: TextStyle(
                                    fontSize: 14, color: DSColors.color_FF3B30),
                              )
                            ],
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 2),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 1),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: DSColors.color_F8),
                            child: Text(
                              item.title ?? "",
                              style: TextStyle(
                                  color: DSColors.black6, fontSize: 12),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 4),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    DateTime.fromMicrosecondsSinceEpoch(
                                            item.createdTime ?? 0)
                                        .format(format: "yyyy-MM-dd HH:mm:ss"),
                                    style: TextStyle(
                                        color: DSColors.black9, fontSize: 12),
                                  ),
                                ),
                                Text(
                                  item.statusName ?? "",
                                  style: TextStyle(
                                      fontSize: 12,
                                      color:
                                          (item.status == 4 || item.status == 2)
                                              ? DSColors.black6
                                              : DSColors.color_FF3B30),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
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
  Future<void> toDetails(UnExamineInfoList item) async {
    /*
    final data = {
      "appTitle": "全部交易详情",
      "image": image.isEmpty
          ? "assets/images/wallet/wallet_yinhangka.png"
          : image.isEmpty,
      "title": "",
      "money": item.amountYuan,
      "subTitle": SettlementWithdrawalDetails.getTypeTitle(
          item.type ?? "", item.relationType ?? ""),
      "data": [
        {"key": "商品名称", "value": item.title},
        {"key": "当前状态", "value": "交易成功"},
        {"key": "交易类型", "value": "提现"},
        {
          "key": "提现日期",
          "value": DateTime.fromMicrosecondsSinceEpoch(item.createdTime ?? 0)
              .format(format: "yyyy-MM-dd HH:mm:ss")
        },
        {"key": "交易单号", "value": item.code},
        {"key": "备注", "value": item.statusName},
      ]
    };

    Get.toNamed<dynamic>(UserPageKeys.settlementWithdrawalDetails,
        arguments: data);

     */

    // String image = "";
    // if ((item.picture ?? "").toString().startsWith("http")) {
    //   image = item.picture!;
    // } else {
    //   final temp = Commons.getGoodsImg(item.picture);
    //   image = temp.isNotEmpty ? temp[0].toString() : "";
    // }
    // final data = <String, dynamic>{};
    // List<Map<String, String>> keyValues = <Map<String, String>>[];
    // data["appTitle"] = "全部交易详情";
    // data["image"] =
    //     image.isEmpty ? "assets/images/wallet/wallet_gift.png" : image;
    // data["money"] =
    //     "${item.type == "type_pay" ? "-" : ""}￥${item.amountYuan ?? ""}";
    //
    // final typeRow = {
    //   "key": "交易类型",
    //   "value": SettlementWithdrawalDetails.getTypeTitle(
    //       item.type ?? "", item.relationType ?? "")
    // };
    // final dayRow = {
    //   "key": item.type != "type_income" ? "支付时间" : "收入时间",
    //   "value": DateTime.fromMillisecondsSinceEpoch(item.tradingTime ?? 0)
    //       .format(format: "yyyy年MM月dd日 HH:mm:ss")
    // };
    //
    // if (item.relationType == "relation_type_customer_order") {
    //   /// 拿订单
    //   final value = await Get.find<OrderController>()
    //       .getOrderDetailsByProfit(relationCode: item.relationCode ?? "");
    //
    //   String typeTitle = "";
    //   var fromStoreName = value.onshelfStore?.name ?? '';
    //   var userName = value.user?.nickname ?? '';
    //
    //   if (item.type == 'type_pay') {
    //     typeTitle = '购买-从' + fromStoreName + '买入';
    //   } else if (item.type == 'type_income') {
    //     typeTitle = '卖出-给' + userName;
    //     // if (item.status != 2 && item.status != 4) {
    //     //   subTitle = item.result ?? "";
    //     // }
    //   } else if (item.type == 'type_refund') {
    //     typeTitle =
    //         '商家-' + (value.store?.name ?? "") + '-' + (item.statusName ?? "");
    //   }
    //
    //   data["title"] = typeTitle;
    //   data["subTitle"] = SettlementWithdrawalDetails.getTypeTitle(
    //       item.type ?? "", item.relationType ?? "");
    //   keyValues.add({"key": "商品名称", "value": value.productName ?? ""});
    //   keyValues.add({"key": "当前状态", "value": item.statusName ?? ""});
    //   keyValues.add(typeRow);
    //   keyValues.add(dayRow);
    //   if (item.code != null) {
    //     keyValues.add({"key": "交易单号", "value": item.code!});
    //   }
    //   if (item.relationCode != null) {
    //     keyValues.add({"key": "商户单号", "value": item.relationCode!});
    //   }
    //   if (item.payMode != null) {
    //     keyValues.add({
    //       "key": "支付方式",
    //       "value": item.payMode == "WEIXIN_GZH" ? "微信支付" : "银联支付"
    //     });
    //   }
    //   keyValues.add({"key": "备注", "value": item.statusName ?? ""});
    // } else if (item.relationType == "relation_type_merchant_pay") {
    //   /// 入驻续费
    //   final value = await Get.find<CompanyController>()
    //       .getMerchantByPayCode(payCode: item.relationCode ?? "");
    //   data["title"] = item.summary ?? "";
    //   keyValues.add({"key": "入驻企业", "value": value.name ?? ""});
    //   keyValues.add(typeRow);
    //   keyValues.add(dayRow);
    //   if (item.code != null) {
    //     keyValues.add({"key": "交易单号", "value": item.code!});
    //   }
    //   if (item.relationCode != null) {
    //     keyValues.add({"key": "商户单号", "value": item.relationCode!});
    //   }
    //   if (item.payMode != null) {
    //     keyValues.add({
    //       "key": "支付方式",
    //       "value": item.payMode == "WEIXIN_GZH" ? "微信支付" : "银联支付"
    //     });
    //   }
    //   keyValues.add({"key": "备注", "value": item.statusName ?? ""});
    // } else if (item.relationType == "relation_type_gift") {
    //   /// 打赏消费
    //   final value =
    //       await controller.getGiftHistory(code: item.relationCode ?? "");
    //   data["title"] = item.type == "type_pay"
    //       ? '打赏-给' + (value.toUserNickname ?? "")
    //       : "打赏-来自" + (value.fromUserNickname ?? "");
    //
    //   keyValues.add({
    //     "key": item.type == 'type_pay' ? '给Ta打赏' : '收到打赏',
    //     "value": (item.amountYuan ?? "")
    //   });
    //   keyValues.add({"key": "当前状态", "value": item.statusName ?? ""});
    //   keyValues.add(typeRow);
    //   keyValues.add(dayRow);
    //   if (item.code != null) {
    //     keyValues.add({"key": "交易单号", "value": item.code!});
    //   }
    //   if (item.relationCode != null) {
    //     keyValues.add({"key": "商户单号", "value": item.relationCode!});
    //   }
    //   if (item.payMode != null) {
    //     keyValues.add({
    //       "key": "支付方式",
    //       "value": item.payMode == "WEIXIN_GZH" ? "微信支付" : "银联支付"
    //     });
    //   }
    //   keyValues.add({"key": "备注", "value": item.statusName ?? ""});
    // } else if (item.relationType == "relation_type_token_recharge") {
    //   /// 会员充值
    //   data["title"] = item.summary ?? "";
    //   keyValues.add({"key": "当前状态", "value": item.statusName ?? ""});
    //   keyValues.add(typeRow);
    //   keyValues.add(dayRow);
    //   if (item.code != null) {
    //     keyValues.add({"key": "交易单号", "value": item.code!});
    //   }
    //   if (item.relationCode != null) {
    //     keyValues.add({"key": "商户单号", "value": item.relationCode!});
    //   }
    //   if (item.payMode != null) {
    //     keyValues.add({
    //       "key": "支付方式",
    //       "value": item.payMode == "WEIXIN_GZH" ? "微信支付" : "银联支付"
    //     });
    //   }
    //   keyValues.add({"key": "备注", "value": item.statusName ?? ""});
    // } else if (item.relationType == "relation_type_pay_user") {
    //   /// 个人代理
    //   data["title"] = item.summary ?? "";
    //   keyValues.add({"key": "当前状态", "value": item.statusName ?? ""});
    //   keyValues.add(typeRow);
    //   keyValues.add(dayRow);
    //   if (item.code != null) {
    //     keyValues.add({"key": "交易单号", "value": item.code!});
    //   }
    //   if (item.relationCode != null) {
    //     keyValues.add({"key": "商户单号", "value": item.relationCode!});
    //   }
    //   if (item.payMode != null) {
    //     keyValues.add({
    //       "key": "支付方式",
    //       "value": item.payMode == "WEIXIN_GZH" ? "微信支付" : "银联支付"
    //     });
    //   }
    //   keyValues.add({"key": "备注", "value": item.statusName ?? ""});
    // } else if (item.relationType == "relation_type_member_balance_refund") {
    //   /// 预充值退款
    //   data["title"] = item.summary ?? "";
    //   keyValues.add({"key": "当前状态", "value": item.statusName ?? ""});
    //   keyValues.add(typeRow);
    //   keyValues.add(dayRow);
    //   if (item.code != null) {
    //     keyValues.add({"key": "交易单号", "value": item.code!});
    //   }
    //   if (item.relationCode != null) {
    //     keyValues.add({"key": "商户单号", "value": item.relationCode!});
    //   }
    //   if (item.payMode != null) {
    //     keyValues.add({
    //       "key": "支付方式",
    //       "value": item.payMode == "WEIXIN_GZH" ? "微信支付" : "银联支付"
    //     });
    //   }
    //   keyValues.add({"key": "备注", "value": item.statusName ?? ""});
    // } else if (item.relationType == "relation_type_merchant_service") {
    //   /// 增值服务
    //   data["title"] = item.summary ?? "";
    //   keyValues.add({"key": "当前状态", "value": item.statusName ?? ""});
    //   keyValues.add(typeRow);
    //   keyValues.add(dayRow);
    //   if (item.code != null) {
    //     keyValues.add({"key": "交易单号", "value": item.code!});
    //   }
    //   if (item.relationCode != null) {
    //     keyValues.add({"key": "商户单号", "value": item.relationCode!});
    //   }
    //   if (item.payMode != null) {
    //     keyValues.add({
    //       "key": "支付方式",
    //       "value": item.payMode == "WEIXIN_GZH" ? "微信支付" : "银联支付"
    //     });
    //   }
    //   keyValues.add({"key": "备注", "value": item.statusName ?? ""});
    // } else if (item.relationType == "relation_type_group") {
    //   /// 红包
    //   data["title"] = item.summary ?? "";
    //   keyValues.add({"key": "当前状态", "value": "交易成功"});
    //   keyValues.add({"key": "交易类型", "value": "红包"});
    //   keyValues.add(dayRow);
    //   if (item.code != null) {
    //     keyValues.add({"key": "交易单号", "value": item.code!});
    //   }
    //   if (item.relationCode != null) {
    //     keyValues.add({"key": "商户单号", "value": item.relationCode!});
    //   }
    //   if (item.payMode != null) {
    //     keyValues.add({
    //       "key": "支付方式",
    //       "value": item.payMode == "WEIXIN_GZH" ? "微信支付" : "银联支付"
    //     });
    //   }
    //   keyValues.add({"key": "备注", "value": item.statusName ?? ""});
    // }
    // data["data"] = keyValues;
    // Get.toNamed<dynamic>(UserPageKeys.settlementWithdrawalDetails,
    //     arguments: data);
  }
}
