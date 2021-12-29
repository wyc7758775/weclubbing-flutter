import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/record_list_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/member_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/growth_and_integral.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/pre_charge.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/widgets/merchant_card_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/widgets/merchant_card_list_item_pre_charge.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/record_list_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

///  会员积分详情、成长值、预充值页
@GetXRouteGetPage(
    name: MemberCardManagerKeys.merchantCardDetailsInfo,
    binding: RecordListPageBinding)
class MerchantCardDetailsInfo extends StatelessWidget {
  ///  构造
  MerchantCardDetailsInfo({Key? key}) : super(key: key);

  ///  控制器
  final controller = Get.find<MemberCardDetailsController>();

  ///  积分、成长值列表控制器
  final listController =
      DSListController<GrowthAndIntegralHistoryPageForClientValue>();

  ///  预充值列表控制器
  final preChargeController = DSListController<PreChargeListValue>();

  ///
  final map = Get.parameters;

  ///  所有分类
  final typeString = ['全部', '预充值', '购买支付', '签到', "手动调整"];

  ///  显示分类
  final _showType = false.obs;

  ///  时间
  final _time = DateTime.now().obs;

  ///  时间
  DateTime get time => _time.value;

  ///  时间
  set time(DateTime value) {
    _time(value);
    _time.refresh();
  }

  ///  分类index
  final _typeIndex = 0.obs;

  ///  分类index
  int get typeIndex => _typeIndex.value;

  ///  分类index
  set typeIndex(int value) {
    _typeIndex(value);
  }

  final _recharge = 0.obs;

  final _expend = 0.obs;

  @override
  Widget build(BuildContext context) {
    return PageWidget(titleLabel: map['title'], body: body());
  }

  ///  body
  Widget body() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 小喇叭文本提示
        if (map['title'] != "预充值记录") hidden(),
        // 条件筛选
        conditionScreening(),
        //  预充值记录显示统计
        if (map['title'] == "预充值记录") _sumMoney(),
        Obx(() {
          return _showType.value ? typeWidget() : Container();
        }),
        Expanded(child: (map['title'] != "预充值记录") ? list() : preChargeList())
      ],
    );
  }

  ///  小喇叭文本提示
  Widget hidden() {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(vertical: 5),
      margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: DSColors.main_color_blue.withOpacity(0.1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications,
              size: 14.0, color: DSColors.main_color_blue),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
                (map['title'] == "积分查询")
                    ? "当您购买商品或参与商家活动即可获得相应的积分"
                    : "当您进行预充值或消费即可获得相应的成长值",
                style: Get.context!.t12.color_2e6dff(Get.context!),
                overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }

  ///  条件筛选
  Widget conditionScreening() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DSTouchable(
            onPress: _changeTime,
            child: Container(
              margin: const EdgeInsets.only(left: 12),
              child: Row(
                children: [
                  Obx(
                    () => Text(
                      "${time.year}年${time.month}月",
                      style: Get.context!.t12.color_black(Get.context!),
                    ),
                  ),
                  Icon(Icons.arrow_drop_down, color: DSColors.black, size: 18),
                ],
              ),
            ),
          ),
          DSTouchable(
            onPress: () {
              _showType(!_showType.value);
            },
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              child: Row(
                children: [
                  Obx(
                    () => Text(
                      (map['title'] == "预充值记录")
                          ? controller.preChargeType[typeIndex].value ?? ""
                          : typeString[typeIndex],
                      style: Get.context!.t12.color_black(Get.context!),
                    ),
                  ),
                  Icon(Icons.arrow_drop_down, color: DSColors.black, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  ///  条件筛选
  Widget typeWidget() {
    return Container(
      width: MediaQuery.of(Get.context!).size.width,
      height: 100,
      color: DSColors.white,
      child: GridView(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              childAspectRatio: 2, maxCrossAxisExtent: 100),
          children: map['title'] == "预充值记录" ? preChargeType() : type()),
    );
  }

  ///  成长值，积分记录分类
  List<Widget> type() {
    return typeString
        .asMap()
        .keys
        .map((e) => DSTouchable(
              onPress: () {
                typeIndex = e;
                _showType(false);
                map['title'] == "预充值记录"
                    ? preChargeController.refresh()
                    : listController.refresh();
              },
              child: Container(
                margin: const EdgeInsets.fromLTRB(6, 12, 6, 6),
                padding: const EdgeInsets.symmetric(vertical: 6),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: typeIndex == e
                        ? DSColors.main_color_blue
                        : DSColors.black26,
                    borderRadius: BorderRadius.circular(24)),
                child: Text(
                  typeString[e],
                  style: Get.context!.t13.copyWith(
                      color: typeIndex == e ? DSColors.white : DSColors.black),
                ),
              ),
            ))
        .toList();
  }

  ///  预充值记录分类
  List<Widget> preChargeType() {
    if (controller.preChargeType.isNotEmpty) {
      return controller.preChargeType
          .asMap()
          .keys
          .map((e) => DSTouchable(
                onPress: () {
                  typeIndex = e;
                  _showType(false);
                  map['title'] == "预充值记录"
                      ? preChargeController.refresh()
                      : listController.refresh();
                },
                child: Container(
                  margin: const EdgeInsets.fromLTRB(6, 12, 6, 6),
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: typeIndex == e
                          ? DSColors.main_color_blue
                          : DSColors.black26,
                      borderRadius: BorderRadius.circular(24)),
                  child: Text(
                    controller.preChargeType[e].value.toString(),
                    style: Get.context!.t13.copyWith(
                        color:
                            typeIndex == e ? DSColors.white : DSColors.black),
                  ),
                ),
              ))
          .toList();
    } else {
      return [
        DSTouchable(
          onPress: () {
            controller.initData();
          },
          child: Container(
            margin: const EdgeInsets.fromLTRB(6, 12, 6, 6),
            padding: const EdgeInsets.symmetric(vertical: 6),
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: DSColors.main_color_blue,
                borderRadius: BorderRadius.circular(24)),
            child: Text(
              "无数据点击重新加载！",
              style: Get.context!.t13.copyWith(color: DSColors.white),
            ),
          ),
        )
      ];
    }
  }

  ///  list 积分、成长值
  Widget list() {
    return DSList<GrowthAndIntegralHistoryPageForClientValue>.list(
        listController: listController,
        requestNetworkData: (int index) async {
          final result = await controller.getIntegral(
              index: index,
              typeIndex: typeIndex,
              dateTime: time,
              type: map['title'] == "积分查询" ? "integral" : "growth");
          return DSListRequestNetworkResult<
                  GrowthAndIntegralHistoryPageForClientValue>(
              data: ((result.historyPageForClient ?? []).isNotEmpty)
                  ? result.historyPageForClient![0].value
                  : <GrowthAndIntegralHistoryPageForClientValue>[],
              noMore: ((result.historyPageForClient ?? []).isEmpty) ||
                  (result.historyPageForClient?[0].value?.length ?? 0) < 20);
        },
        itemBuilder:
            (GrowthAndIntegralHistoryPageForClientValue item, int index) {
          return MerchantCardListItem(
            item: item,
            showUnderscore: index != listController.list.length - 1,
          );
        });
  }

  ///  list 预充值
  Widget preChargeList() {
    return DSList<PreChargeListValue>.list(
        listController: preChargeController,
        requestNetworkData: (int index) async {
          final result = await controller.getPreChargeData(
              type: controller.preChargeType[typeIndex].code ?? "",
              index: index,
              dateTime: time);
          _recharge(
              (result.xList ?? []).isNotEmpty ? result.xList![0].recharge : 0);
          _expend(
              (result.xList ?? []).isNotEmpty ? result.xList![0].expend : 0);
          return DSListRequestNetworkResult<PreChargeListValue>(
              data:
                  (result.xList ?? []).isNotEmpty ? result.xList![0].value : [],
              noMore: (result.xList ?? []).length < 20);
        },
        itemBuilder: (PreChargeListValue item, int index) {
          return MerchantCardListItemPreCharge(
            item: item,
            showUnderscore: index != listController.list.length - 1,
          );
        });
  }

  Widget _sumMoney() {
    return Container(
      margin: const EdgeInsets.all(12),
      child: Obx(() => Text(
            "累计充值¥${(_recharge.value == 0 ? 0 : "${_recharge.value / 100}")} "
            "支出¥${(_expend.value == 0) ? 0 : "${_expend.value / 100}"}",
            style: Get.context!.t12.color_black_40(Get.context!),
          )),
    );
  }

  void _changeTime() {
    DSDatetimePicker.show(
        maxDate: DateTime.now(),
        defaultDate: DateTime.now().subtract(const Duration(days: 1)),
        minDate: DateTime.now().subtract(const Duration(days: 365 * 3)),
        visibleItemCount: 6,
        type: DSDatetimePickerType.yearMonth,
        title: "选择年月",
        onConfirm: (str) {
          time = str;
          map['title'] == "预充值记录"
              ? preChargeController.refresh()
              : listController.refresh();
        });
  }
}
