import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 提现/收入详情
@GetXRouteGetPage(
    name: UserPageKeys.settlementWithdrawalDetails, binding: ProfitBinding)
class SettlementWithdrawalDetails extends GetView<ProfitController> {
  ///
  const SettlementWithdrawalDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ///
    final List<Map<String, String>> temp = [
      {"key": "商品名称", "value": "闺女"},
      {"key": "当前状态", "value": "交易成功"},
      {"key": "交易类型", "value": "订单收益"},
      {"key": "收入时间", "value": "2021年08月15日 18:52:04"},
      {"key": "交易单号", "value": "166666666666"},
      {"key": "商户单号", "value": "133333333"}
    ];

    return PageWidget(
      titleLabel: "全部交易详情",
      body: Container(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Container(
              height: 165,
              margin: const EdgeInsets.only(bottom: 2),
              decoration: BoxDecoration(
                  color: DSColors.white,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.elliptical(20, 20),
                    bottomRight: Radius.elliptical(-20, -20),
                  )),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(17.5),
                      child: Image.network(
                        CardCommon.squareImage,
                        width: 35,
                        height: 35,
                      )),
                  const SizedBox(
                    height: 6,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DSText(
                        data: "卖出-给小娟儿",
                        style: TextStyle(fontSize: 12, color: DSColors.black),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  DSText(
                    data: "￥55.00",
                    style: TextStyle(fontSize: 26, color: DSColors.black),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  DSText(
                    data: "订单收益",
                    style: TextStyle(fontSize: 12, color: DSColors.black9),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                  color: DSColors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  )),
              padding: const EdgeInsets.all(30),
              child: Row(
                children: [
                  Expanded(
                      child: Wrap(
                    spacing: 12,
                    direction: Axis.vertical,
                    children: temp.map((data) {
                      return getRow(data["key"]!, data["value"]!);
                    }).toList(),
                  )),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  ///
  Widget getRow(String key, String value) {
    return Row(
      children: [
        DSText(
          data: key,
          style: TextStyle(fontSize: 12, color: DSColors.black9),
        ),
        const SizedBox(
          width: 30,
        ),
        DSText(
            data: value, style: TextStyle(fontSize: 12, color: DSColors.black3))
      ],
    );
  }
}
