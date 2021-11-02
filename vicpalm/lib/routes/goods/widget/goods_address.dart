import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 地址
class GoodsAddress extends GetView<AddressController> {
  ///
  GoodsAddress({Key? key, required this.goods}) : super(key: key);

  ///
  final GetGoodsInfoResponseData goods;

  ///
  final goodsController = Get.find<GoodsInfoController>();

  ///
  final userController = Get.find<UserController>();

  ///
  final nameController = TextEditingController();

  ///
  final phoneController = TextEditingController();

  ///
  final addController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      /// 收货人
      final String name = controller.customerChooseAddress.linkman ?? "";

      /// 手机
      final String phone = controller.customerChooseAddress.phone ?? "";

      /// 地址
      final String address = controller.customerChooseAddress.address ?? "";

      /// 是否支持退货
      final _returnAble = goods.product?.returnAble == 1 ? "支持退货退款" : "不支持退货退款";

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        color: DSColors.white,
        child: Column(
          children: [
            name != ""
                ? Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "收货地址",
                            style:
                                TextStyle(fontSize: 14, color: DSColors.black3),
                          ),
                          DSTouchable(
                            onPress: () {
                              Get.toNamed<dynamic>(
                                  AddressPageKeys.receivingAddressPage);
                            },
                            child: Row(
                              children: [
                                Text(
                                  "地址管理",
                                  style: TextStyle(
                                      fontSize: 14, color: DSColors.black3),
                                ),
                                Icon(Icons.keyboard_arrow_right,
                                    color: DSColors.black6, size: 18)
                              ],
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                DSText(
                                  data: name,
                                  style: TextStyle(
                                      color: DSColors.black,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                ),
                                DSText(
                                  data: phone,
                                  style: TextStyle(
                                      color: DSColors.black,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: DSText(
                                    data: address,
                                    style: TextStyle(
                                      color: DSColors.black6,
                                      fontSize: 12,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                : inPut(),
            Row(
              children: [
                Text(
                  _returnAble,
                  style: TextStyle(fontSize: 14, color: DSColors.black),
                )
              ],
            )
          ],
        ),
      );
    });
  }

  /// 收货地址标题
  TextStyle get title1 => TextStyle(fontSize: 14, color: DSColors.black6);

  /// 收货地址内容
  TextStyle get content => TextStyle(fontSize: 14, color: DSColors.black3);

  ///  地址输入区域
  Widget inPut() {
    return Container(
      color: DSColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("收货地址", style: content),
          addItem("姓名：", nameController),
          addItem("手机号：", phoneController),
          Row(
            children: [
              Text("省 市 区:", style: title1),
              Text(" ", style: content),
              Expanded(child: Container()),
              DSTouchable(
                  child: Row(
                children: [
                  const Icon(Icons.location_on_outlined, size: 20),
                  Text('定位', style: content),
                ],
              ))
            ],
          ),
          addItem("详细地址：", addController),
        ],
      ),
    );
  }

  ///  地址item
  Widget addItem(String title, TextEditingController controller) {
    return Row(
      children: [
        Text(title, style: title1),
        Flexible(
          child: TextField(
            controller: controller,
            textAlign: TextAlign.right,
            decoration: const InputDecoration(border: InputBorder.none),
          ),
        ),
      ],
    );
  }
}
