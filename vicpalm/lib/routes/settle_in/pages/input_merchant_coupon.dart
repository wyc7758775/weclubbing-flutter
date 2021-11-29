import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/settle_in_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(
    name: SettlePageKeys.inputMerchantCoupon, middlewares: [MustSignIn])

/// 填写企业优惠券
class InputMerchantCoupon extends StatefulWidget {
  ///
  const InputMerchantCoupon({Key? key}) : super(key: key);

  @override
  _InputMerchantCoupon createState() => _InputMerchantCoupon();
}

class _InputMerchantCoupon extends State<InputMerchantCoupon> {
  ///短名称
  final services = <FeePayInfoList>[].obs;

  final ticketCode = "".obs;

  ///
  final ticketCodeController = TextEditingController();

  final textControllers = <String, TextEditingController>{}.obs;

  final couponArray = <FeePayServicesEntity>[];

  ///初始化
  @override
  void initState() {
    super.initState();

    ///赋值
    ticketCode(Get.parameters["ticketCode"] as String);
    services(Get.arguments as List<FeePayInfoList>);
    ticketCodeController.text = ticketCode.value;
  }

  /// 初始化控制器
  @override
  Widget build(BuildContext context) {
    final widgetArray = <Widget>[];
    textControllers.clear();
    for (var i = 0; i < services.length; i++) {
      final item = services[i];
      final name = item.name ?? "";
      final code = item.code ?? "";
      if (name != "" && code != "") {
        final textController = TextEditingController();
        textControllers[code] = textController;
        if (item.ticketCode != null) {
          textController.text = item.ticketCode!;
        }

        ///couponArray[code].ticketCode = val

        widgetArray.add(getServiceItem(name, textController));
      }
    }

    return PageWidget(
        titleLabel: '充值券',
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    decoration: BoxDecoration(color: context.color_f1f2f5),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    child: Column(
                      children: [
                        // getServiceItem("入驻优惠券", ticketCodeController),
                        // const SizedBox(height: 12),
                        Column(
                          children: widgetArray,
                        ),
                        DSButton(
                          text: "保存",
                          type: DSButtonType.primary,
                          size: DSButtonSize.large,
                          mainAxisSize: MainAxisSize.max,
                          onPress: () {
                            couponArray.clear();
                            final map = <String, dynamic>{};
                            for (int i = 0; i < services.length; i++) {
                              final item = services[i];
                              if (textControllers[item.code] != null) {
                                final coupon = FeePayServicesEntity();
                                coupon.code = item.code;
                                coupon.ticketCode =
                                    textControllers[item.code]!.text;
                                couponArray.add(coupon);
                              }
                            }
                            map["ticketCode"] = ticketCodeController.text;
                            map["services"] = couponArray;

                            ///刷新控制器入驻金额
                            Get.back<dynamic>(result: couponArray);
                          },
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  ///普通企业入驻
  Widget getServiceItem(String name, TextEditingController textController) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
          color: context.color_ffffff,
          borderRadius: const BorderRadius.all(
            Radius.circular(12),
          )),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: context.t16.normal),
          Container(
            ///限制宽度
            width: 343,
            height: 50,
            padding: const EdgeInsets.only(left: 8, right: 8),
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
                color: context.color_f1f2f5,
                borderRadius: const BorderRadius.all(
                  Radius.circular(12),
                )),
            child: TextField(
              controller: textController,
              maxLines: 1,
              maxLength: 20,
              textAlign: TextAlign.start,
              style: context.t16.normal,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                hintText: "请输入券码",
                counterText: '',
                hintStyle: context.t12.light,
                border: const OutlineInputBorder(
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) {
                ///
                //value = val;
              },
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
