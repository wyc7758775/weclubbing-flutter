import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/customer_order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';

/// 未审核未到账详情
@GetXRouteGetPage(
    name: UserPageKeys.unExamineUnArrivalDetails, binding: ProfitBinding)
// ignore: must_be_immutable
class UnExamineUnArrivalDetails extends StatelessWidget {
  ///
  UnExamineUnArrivalDetails({Key? key}) : super(key: key);

  /// 订单控制器
  final controller = Get.find<OrderController>();

  /// 订单实体
  final orderInfo = CustomerOrderInfoEntity().obs;

  /// 订单号
  final orderCode = Get.parameters["relationCode"];

  /// 是否复制
  final copy = false.obs;

  /// 未到账1，未审核0
  final type = Get.parameters["type"];

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: Get.parameters["title"] ?? "",
      backgroundColor: DSColors.white,
      body: DSLoader(
        request: () async {
          if (type == "1" ||
              Get.parameters["relationType"] ==
                  "relation_type_customer_order") {
            final info = await controller.getCustomerOrderInfo(
                orderCode: orderCode ?? "");

            orderInfo(info);
            if (info.id == null) {
              return const DSLoaderEvent.done(message: "数据异常");
            }
          }
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          String image = "";
          String title = "";
          String attr = "";
          String money = "";
          String totalMoney = "";
          String count = "";
          String skuName = "";
          String orderNo = "";
          String createTime = "";
          String discount = "";
          int carriage = 0;

          if (type == "1") {
            image = Commons.getGoodsPoster(
                (orderInfo.value.productFileUrls ?? []).isNotEmpty
                    ? orderInfo.value.productFileUrls![0].toString()
                    : "");
            title = orderInfo.value.productName ?? "";
            attr = orderInfo.value.productDescription ?? "";

            money =
                "￥${Util.getPriceInFen2yuan(orderInfo.value.price.toString())}";

            totalMoney =
                "￥${Util.getPriceInFen2yuan(orderInfo.value.totalPrice.toString())}";

            count = "x${orderInfo.value.num ?? 0}";
            skuName = orderInfo.value.skuName ?? "";

            if (((orderInfo.value.totalPrice ?? 0) -
                    ((orderInfo.value.price ?? 0) *
                        (orderInfo.value.num ?? 1)) -
                    (orderInfo.value.carriage ?? 0)) !=
                0) {
              discount =
                  "￥${Util.getPriceInFen2yuan(((orderInfo.value.totalPrice ?? 0) - ((orderInfo.value.price ?? 0) * (orderInfo.value.num ?? 1)) - (orderInfo.value.carriage ?? 0)).toString())}";
            }

            if (orderInfo.value.carriage != null) {
              carriage = orderInfo.value.carriage ?? 0;
            }

            orderNo = "订单编号：${orderInfo.value.code}";
            createTime =
                "下单日期：${DateTime.fromMillisecondsSinceEpoch(orderInfo.value.createdTime ?? 0).format(format: "yyyy年MM月dd日 HH:mm:ss")}";
          } else {
            title = Get.parameters["goodsName"] ?? "";
            money = "￥${Get.parameters["goodsPrice"] ?? ""}";
            createTime = "创建日期：${Get.parameters["createTime"] ?? ""}";
            image = Get.parameters["goodsImage"] ?? "";
            orderNo = "订单编号：${orderInfo.value.code}";

            if (image.contains("illustration")) {
              image = Commons.getGoodsPoster(image);
            } else if (image.startsWith("/")) {
              final count = Env().data.apiBaseUrl.lastIndexOf("/");
              final url = Env().data.apiBaseUrl.substring(0, count);

              image = url + image;
            }

            if (Get.parameters["relationType"] ==
                "relation_type_customer_order") {
              image = Commons.getGoodsPoster(
                  (orderInfo.value.productFileUrls ?? []).isNotEmpty
                      ? orderInfo.value.productFileUrls![0].toString()
                      : "");
              title = orderInfo.value.productName ?? "";
              attr = orderInfo.value.productDescription ?? "";

              money =
                  "￥${Util.getPriceInFen2yuan(orderInfo.value.price.toString())}";

              totalMoney =
                  "￥${Util.getPriceInFen2yuan(orderInfo.value.totalPrice.toString())}";

              count = "x${orderInfo.value.num ?? 0}";
              skuName = orderInfo.value.skuName ?? "";

              if (((orderInfo.value.totalPrice ?? 0) -
                      ((orderInfo.value.price ?? 0) *
                          (orderInfo.value.num ?? 1)) -
                      (orderInfo.value.carriage ?? 0)) !=
                  0) {
                discount =
                    "￥${Util.getPriceInFen2yuan(((orderInfo.value.totalPrice ?? 0) - ((orderInfo.value.price ?? 0) * (orderInfo.value.num ?? 1)) - (orderInfo.value.carriage ?? 0)).toString())}";
              }

              if (orderInfo.value.carriage != null) {
                carriage = orderInfo.value.carriage ?? 0;
              }

              orderNo = "订单编号：${orderInfo.value.code}";
              createTime =
                  "下单日期：${DateTime.fromMillisecondsSinceEpoch(orderInfo.value.createdTime ?? 0).format(format: "yyyy年MM月dd日 HH:mm:ss")}";
            }

            // if (!image.startsWith("http")) {
            //   image = Commons.getGoodsPoster(image);
            // }
          }

          return Column(
            children: [
              Container(
                padding: const EdgeInsets.only(top: 24, bottom: 12),
                color: DSColors.white,
                child: Column(
                  children: [
                    Text(Get.parameters["subTitle"] ?? "",
                        style: TextStyle(color: DSColors.black6, fontSize: 14)),
                    const SizedBox(height: 8),
                    Text(Get.parameters["money"] ?? "",
                        style: TextStyle(color: DSColors.black3, fontSize: 24)),
                  ],
                ),
              ),
              Container(
                height: 12,
                color: DSColors.color_F8,
              ),
              Container(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    IntrinsicHeight(
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: image.startsWith("http")
                                ? Image.network(image,
                                    width: 80, height: 80, fit: BoxFit.cover)
                                : Image.asset(image,
                                    width: 80, height: 80, fit: BoxFit.cover),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                        child: Text(
                                      title,
                                      style: TextStyle(
                                          fontSize: 14, color: DSColors.black3),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    )),
                                    Text(
                                      money,
                                      style: TextStyle(
                                          color: DSColors.black3, fontSize: 14),
                                    ),
                                  ],
                                ),
                                if (attr.isNotEmpty)
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          attr,
                                          style: TextStyle(
                                              color: DSColors.black6,
                                              fontSize: 13),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                      )
                                    ],
                                  ),
                                /*
                                if (type != "1" &&
                                    Get.parameters["relationType"] ==
                                        "relation_type_customer_order")
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        count,
                                        style: TextStyle(
                                            color: DSColors.black6,
                                            fontSize: 13),
                                      ),
                                    ],
                                  ),

                                 */
                                Expanded(child: Container()),
                                if (skuName.isNotEmpty)
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        skuName,
                                        style: TextStyle(
                                            color: DSColors.black6,
                                            fontSize: 13),
                                      ),
                                      Text(
                                        count,
                                        style: TextStyle(
                                            color: DSColors.black6,
                                            fontSize: 13),
                                      ),
                                    ],
                                  )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    if (discount.isNotEmpty) const SizedBox(height: 8),
                    if (discount.isNotEmpty)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "折扣",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 14),
                          ),
                          Text(
                            discount,
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 14),
                          ),
                        ],
                      ),
                    if (carriage > 0) const SizedBox(height: 8),
                    if (carriage > 0)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "运费(快递)",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 14),
                          ),
                          Text(
                            "￥${Util.getPriceInFen2yuan(carriage.toString())}",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 14),
                          ),
                        ],
                      ),
                    if (totalMoney.isNotEmpty) const SizedBox(height: 12),
                    if (totalMoney.isNotEmpty)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "商品总价",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 14),
                          ),
                          Text(
                            totalMoney,
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 14),
                          )
                        ],
                      ),
                  ],
                ),
              ),
              Container(
                height: 12,
                color: DSColors.color_F8,
              ),
              Container(
                padding: const EdgeInsets.only(left: 12, right: 12, top: 18),
                color: DSColors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (type == "1" ||
                        Get.parameters["relationType"] ==
                            "relation_type_customer_order")
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              orderNo,
                              style: TextStyle(
                                  color: DSColors.black6, fontSize: 12),
                            ),
                          ),
                          DSTouchable(
                            onPress: () {
                              Clipboard.setData(
                                      ClipboardData(text: orderInfo.value.code))
                                  .then((value) {
                                DSToast.show(text: "已复制");
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 4, vertical: 2),
                              decoration: BoxDecoration(
                                border: Border.all(color: DSColors.black6),
                              ),
                              child: Obx(() {
                                return Text(
                                  copy.value ? "已复制" : "复制",
                                  style: TextStyle(
                                      color: DSColors.black6, fontSize: 11),
                                );
                              }),
                            ),
                          )
                        ],
                      ),
                    if (type == "1" ||
                        Get.parameters["relationType"] ==
                            "relation_type_customer_order")
                      const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          createTime,
                          style:
                              TextStyle(color: DSColors.black6, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
