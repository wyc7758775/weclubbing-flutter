import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/choose_coupon_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/choose_coupon_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/widgets/choose_coupon_item.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/choose_coupon_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

///  选择优惠券页
@GetXRouteGetPage(
    name: MemberCardManagerKeys.chooseCouponPage, binding: ChooseCouponBindings)
class ChooseCouponPage extends StatelessWidget {
  ///  构造
  ChooseCouponPage({Key? key}) : super(key: key);

  ///  页面传参说明 预充值券传参 <String,String>
  // "type": , 类型 1是预充值券 0是购买商品时的优惠券
  //  预充值需要传：
  // "type","storeCode"商家code,"price"充值金额
  // 商品优惠券时要传
  // "type"

  /// 控制器
  final controller = Get.find<ChooseCouponController>();

  ///  列表控制器
  final listController = DSListController<CouponList>();

  @override
  Widget build(BuildContext context) {
    ///  页面传参
    var map = Get.parameters;
    try {
      controller.price = int.parse(map["price"] ?? "0");
    } on Exception catch (e) {
      Logger().debug("price转换失败", error: e);
    }
    controller.userChoose = -1;
    return PageWidget(
        titleLabel: "我的券", bottomNavigationBar: bottom(), body: body());
  }

  ///  body
  Widget body() {
    return (Get.parameters["type"] == "1")
        ? DSList<CouponList>.list(
            listController: listController,
            requestNetworkData: (int index) async {
              final result = await controller.getPreCharge(
                  storeCode: Get.parameters["storeCode"] ?? "");
              return DSListRequestNetworkResult<CouponList>(
                  data: result, noMore: true);
            },
            itemBuilder: (CouponList item, int index) {
              return ChooseCouponItem(
                item: item,
                index: index,
              );
            })
        : const Text("type else");
  }

  ///  底部
  Widget bottom() {
    return Container(
      height: 48,
      width: MediaQuery.of(Get.context!).size.width,
      color: DSColors.white,
      child: Row(
        children: [
          const SizedBox(width: 12),
          Text("赠送", style: Get.context!.t14.color_858c96(Get.context!)),
          Text("¥", style: Get.context!.t12.color_2e6dff(Get.context!)),
          Obx(() {
            if (controller.userChoose >= 0) {
              ///  优惠金额
              var count = '';
              var item = controller.couponList[controller.userChoose];
              switch (item.typeCode) {
                case "full_reduction_coupon":
                  count = item.rebatePriceYuan.toString();
                  break;
                case "pre_charge_coupon":
                  count = item.rebatePriceYuan.toString();
                  break;
                case "cash_coupon":
                  count = item.cashAmountYuan.toString();
                  break;
              }
              return Text(count,
                  style: Get.context!.t14.color_2e6dff(Get.context!));
            } else {
              return Text("0",
                  style: Get.context!.t14.color_2e6dff(Get.context!));
            }
          }),
          Expanded(child: Container()),
          Obx(
            () => controller.userChoose >= 0
                ? Text("已选1张券",
                    style: Get.context!.t12.color_858c96(Get.context!))
                : Text("已选0张券",
                    style: Get.context!.t12.color_858c96(Get.context!)),
          ),
          const SizedBox(width: 12),
          DSTouchable(
            onPress: () {
              //  确定
              Get.back<dynamic>(
                  result: controller.couponList[controller.userChoose]);
            },
            child: Container(
              height: 36,
              width: 100,
              margin: const EdgeInsets.only(right: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: DSColors.main_color_blue,
                borderRadius: BorderRadius.circular(18),
              ),
              child:
                  Text("确定", style: Get.context!.t12.color_white(Get.context!)),
            ),
          ),
        ],
      ),
    );
  }
}
