import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/record_list_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/record_list_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

///  会员积分详情、成长值、预充值页
@GetXRouteGetPage(
    name: MemberCardManagerKeys.merchantCardDetailsInfo,
    binding: RecordListPageBinding)
class MerchantCardDetailsInfo extends StatelessWidget {
  ///  构造
  MerchantCardDetailsInfo({Key? key}) : super(key: key);

  ///
  final map = Get.parameters;

  @override
  Widget build(BuildContext context) {
    return PageWidget(titleLabel: map['title'], body: body());
  }

  ///  body
  Widget body() {
    return Column(
      children: [
        // 小喇叭文本提示
        if (map['title'] != "预充值记录") hidden(),
        // 条件筛选
        conditionScreening(),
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        DSTouchable(
          onPress: _changeTime,
          child: Container(
            margin: const EdgeInsets.only(left: 12),
            child: Row(
              children: [
                Text(
                  "2021年12月",
                  style: Get.context!.t12.color_black(Get.context!),
                ),
                Icon(Icons.arrow_drop_down, color: DSColors.black, size: 18),
              ],
            ),
          ),
        ),
        DSTouchable(
          onPress: _changeType,
          child: Container(
            margin: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                Text(
                  "全部",
                  style: Get.context!.t12.color_black(Get.context!),
                ),
                Icon(Icons.arrow_drop_down, color: DSColors.black, size: 18),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _changeTime() {
    DSDatetimePicker.show(
        visibleItemCount: 6,
        type: DSDatetimePickerType.yearMonth,
        title: "选择年月",
        onConfirm: (str) {
          print("startTime" + str.toString());
        });
  }

  void _changeType() {}
}
