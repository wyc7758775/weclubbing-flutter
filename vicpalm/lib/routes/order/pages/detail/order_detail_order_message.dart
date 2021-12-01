import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/module_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 订单信息
class OrderDetailOrderMessage extends StatelessWidget {
  ///
  OrderDetailOrderMessage({Key? key, required this.orderDetailEntity})
      : super(key: key);

  ///
  final OrderInfoEntity orderDetailEntity;

  ///
  final _orderController = Get.find<OrderController>();

  @override
  Widget build(BuildContext context) {
    String defaultPayMode = '未支付';
    String? finalPayMode = orderDetailEntity.payMode;
    return ModuleBox(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.only(bottom: context.wbSize.s12),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_F8)),
            ),
            child: Row(
              children: [
                DSText(
                  data: "订单信息",
                  style: context.t16.fw500.color_27292b(context),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_F8)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: context.wbSize.s12,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "订单编号：",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                    Row(
                      children: [
                        DSText(
                          data: orderDetailEntity.code,
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black9),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        DSTouchable(
                            onPress: () {
                              Clipboard.setData(ClipboardData(
                                  text: '${orderDetailEntity.code}'));
                              DSToast.show(text: "复制成功");
                            },
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(20)),
                                border: Border.all(color: DSColors.black9),
                              ),
                              child: DSText(
                                data: "复制",
                                style: TextStyle(
                                    color: DSColors.black9,
                                    fontSize: DSCommonStyles.fontSizePrimary),
                              ),
                            ))
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: context.wbSize.s12,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "购买时间：",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                    DSText(
                      data: DateTime.fromMillisecondsSinceEpoch(
                              orderDetailEntity.createdTime!)
                          .format(format: "yyyy-MM-dd HH:mm")
                          .toString(),
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                  ],
                ),
                SizedBox(
                  height: context.wbSize.s12,
                ),
              ],
            ),
          ),
          SizedBox(
            height: context.wbSize.s12,
          ),
          SizedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSText(
                  data: "支付方式：",
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                ),
                DSText(
                  data: finalPayMode,
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
