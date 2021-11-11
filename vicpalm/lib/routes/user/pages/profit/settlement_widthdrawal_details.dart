import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 提现/收入详情
@GetXRouteGetPage(
    name: UserPageKeys.settlementWithdrawalDetails, binding: ProfitBinding)
// ignore: must_be_immutable
class SettlementWithdrawalDetails extends GetView<ProfitController> {
  ///
  const SettlementWithdrawalDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final data = Get.arguments as Map;

    final temp = data["data"] as List<Map>;

    return PageWidget(
      titleLabel:
          data["appTitle"] == null ? "全部交易详情" : data["appTitle"].toString(),
      body: Column(
        children: [
          Container(
            color: DSColors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                ClipRRect(
                  borderRadius: BorderRadius.circular(17.5),
                  child: data["image"].toString().startsWith("http")
                      ? Image.network(
                          data["image"].toString(),
                          width: 56,
                          height: 56,
                        )
                      : Image.asset(
                          data["image"].toString(),
                          width: 56,
                          height: 56,
                        ),
                ),
                const SizedBox(height: 2),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 56),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          data["title"].toString(),
                          style: TextStyle(fontSize: 14, color: DSColors.black),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  data["money"].toString(),
                  style: TextStyle(
                      fontSize: 24,
                      color: DSColors.black,
                      fontWeight: FontWeight.bold),
                ),
                if ((data["subTitle"] ?? "").toString().isNotEmpty)
                  const SizedBox(height: 2),
                if ((data["subTitle"] ?? "").toString().isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 56),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            data["subTitle"].toString(),
                            style:
                                TextStyle(fontSize: 13, color: DSColors.black9),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 28),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 56),
                  color: DSColors.borderColor,
                  height: 0.5,
                )
              ],
            ),
          ),
          Container(
            color: DSColors.white,
            padding:
                const EdgeInsets.only(left: 56, right: 56, top: 28, bottom: 24),
            child: Column(
              children: temp.map((data) {
                return getRow(data["key"], data["value"]);
              }).toList(),
            ),
          )
        ],
      ),
    );
  }

  ///
  Widget getRow(dynamic key, dynamic value) {
    if ((key ?? "").toString().isEmpty || (value ?? "").toString().isEmpty) {
      return Container();
    }
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 85,
            child: Text(
              key.toString(),
              style: TextStyle(fontSize: 14, color: DSColors.black6),
            ),
          ),
          Expanded(
            child: Text(value.toString(),
                style: TextStyle(fontSize: 14, color: DSColors.black3)),
          )
        ],
      ),
    );
  }

  /// 获取交易类型
  static String getTypeTitle(String type, String relationType) {
    String title = '';
    try {
      if (type == 'type_refund') {
        if (relationType == 'relation_type_customer_order') {
          title = '订单退款';
        } else if (relationType == "relation_type_merchant_pay") {
          title = '入驻续费退款';
        } else if (relationType == 'relation_type_gift') {
          title = '打赏退款';
        } else if (relationType == 'relation_type_pay_user') {
          title = '个人代理';
        }
      } else if (type == 'type_income') {
        if (relationType == 'relation_type_customer_order') {
          title = '订单收益';
        } else if (relationType == "relation_type_merchant_pay") {
          title = '入驻续费收益';
        } else if (relationType == 'relation_type_gift') {
          title = '打赏收益';
        } else if (relationType == 'relation_type_merchant_service') {
          title = '增值服务';
        } else if (relationType == 'relation_type_member_balance_refund') {
          title = '预充值退款';
        } else if (relationType == 'relation_type_pay_user') {
          title = '个人代理';
        }
      } else if (type == 'type_pay') {
        if (relationType == 'relation_type_customer_order') {
          title = '订单购买';
        } else if (relationType == "relation_type_merchant_pay") {
          title = '入驻续费支付';
        } else if (relationType == 'relation_type_gift') {
          title = '打赏消费';
        } else if (relationType == 'relation_type_token_recharge') {
          title = '会员充值';
        } else if (relationType == 'relation_type_pay_user') {
          title = '个人代理';
        }
      }
    } catch (e) {
      title = "";
    }
    return title;
  }
}
