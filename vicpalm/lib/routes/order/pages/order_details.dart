import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 订单详情
class OrderDetails extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "订单详情",
        appBarColor: DSColors.white,
        leadingColor: DSColors.black,
        titleStyle: TextStyle(color: DSColors.black),
        action: [
          DSTouchable(
              child: Icon(
            Icons.headset_mic_outlined,
            size: 35,
            color: DSColors.black3,
          ))
        ],
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _refresh,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        getOrderState(),
                        getConsignee(),
                        getLogistics(),
                        getGoodsList(),
                        getOrderMessage(),
                      ],
                    ),
                  ),
                ),
              ),
              getAction(),
            ],
          ),
        ));
  }

  Future<void> _refresh() async {
    await Future.delayed(
        const Duration(
          seconds: 2,
        ), () {
      return true;
    });
  }

  /// 订单状态
  Widget getOrderState() {
    return Container(
      height: 100,
      padding: const EdgeInsets.only(left: 30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            DSColors.primaryColor,
            DSColors.primaryColor,
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              DSText(
                data: "订单已完成",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: DSColors.white),
              )
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            children: [
              DSText(
                data: "订单已完成",
                style: TextStyle(fontSize: 12, color: DSColors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 收货人
  Widget getConsignee() {
    return Stack(
      children: [
        Container(
          height: 15,
          color: DSColors.primaryColor,
        ),
        Container(
          margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            color: DSColors.white,
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: DSColors.color_E5)),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: DSColors.primaryColor,
                      size: 20,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DSText(
                            data: "啦啦啦德玛西亚 13333333333",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: DSColors.black),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              Expanded(
                                  child: DSText(
                                data:
                                    "我是收货地址，很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长的收货地址",
                                style: TextStyle(
                                    fontSize: 12, color: DSColors.black),
                              ))
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 45,
                child: Center(
                  child: DSTouchable(
                    onPress: () {
                      Clipboard.setData(const ClipboardData(text: "我是复制内容"));
                      DSToast.show(text: "复制成功");
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.library_add_outlined,
                          color: DSColors.primaryColor,
                          size: 25,
                        ),
                        const SizedBox(
                          width: 6,
                        ),
                        DSText(
                          data: "一键复制",
                          style: TextStyle(
                              fontSize: 14, color: DSColors.primaryColor),
                        )
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  /// 物流信息
  Widget getLogistics() {
    return Container(
        height: 55,
        margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: DSColors.white,
        ),
        child: DSTouchable(
          onPress: () {
            Get.toNamed<dynamic>(OrderPageKeys.orderLogistics);
          },
          child: Row(
            children: [
              Icon(
                Icons.local_shipping_outlined,
                color: DSColors.primaryColor,
                size: 20,
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: DSText(
                    data: "已签收，本人签收，投递团员是哈哈哈哈，啦啦啦啦",
                    style: TextStyle(color: DSColors.black, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              Icon(
                Icons.keyboard_arrow_right,
                size: 20,
                color: DSColors.color_E5,
              ),
            ],
          ),
        ));
  }

  /// 商品信息
  Widget getGoodsList() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 50,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(6)),
                  child: Image.network(
                    "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
                    width: 20,
                    height: 20,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: DSText(
                      data: "掌创推荐",
                      style: TextStyle(fontSize: 15, color: DSColors.black),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.only(bottom: 30),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_E5)),
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                    child: Image.network(
                      "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                      child: Container(
                    margin: const EdgeInsets.only(left: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                    child: DSText(
                                  data: "疼讯公司 - 虚拟货币虚拟货币虚拟货币虚拟货币虚拟货币虚拟货币",
                                  style: TextStyle(
                                      fontSize: 14, color: DSColors.black3),
                                  overflow: TextOverflow.ellipsis,
                                )),
                                const SizedBox(
                                  width: 40,
                                ),
                                DSText(
                                  data: "￥18.66",
                                  style: TextStyle(
                                      fontSize: 14, color: DSColors.black3),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                DSText(
                                  data: "20币(个)",
                                  style: TextStyle(
                                      fontSize: 14, color: DSColors.black9),
                                ),
                                DSText(
                                  data: "X1",
                                  style: TextStyle(
                                      fontSize: 14, color: DSColors.black9),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Wrap(
                          spacing: 10,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 2, horizontal: 4),
                              decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(5)),
                                color: DSColors.primaryColor.withOpacity(0.2),
                              ),
                              child: DSText(
                                data: "物流商品",
                                style: TextStyle(
                                    fontSize: 12, color: DSColors.primaryColor),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 2, horizontal: 4),
                              decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(5)),
                                color: DSColors.primaryColor.withOpacity(0.2),
                              ),
                              child: DSText(
                                data: "全民赚佣",
                                style: TextStyle(
                                    fontSize: 12, color: DSColors.primaryColor),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ))
                ],
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_E5)),
            ),
            height: 105,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "商品总价",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                    DSText(
                      data: "￥72.00",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "商品运费",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                    DSText(
                      data: "免邮",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "分享优惠",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                    DSText(
                      data: "-￥0.00",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 90,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "实付金额",
                      style: TextStyle(fontSize: 14, color: DSColors.black3),
                    ),
                    DSText(
                      data: "￥72.00",
                      style: TextStyle(fontSize: 14, color: DSColors.black3),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "订单总额",
                      style: TextStyle(fontSize: 14, color: DSColors.black3),
                    ),
                    DSText(
                      data: "￥72.00",
                      style: TextStyle(fontSize: 14, color: DSColors.black3),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 订单信息
  Widget getOrderMessage() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      child: Column(
        children: [
          Container(
            height: 55,
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_E5)),
            ),
            child: Row(
              children: [
                DSText(
                  data: "订单信息",
                  style: TextStyle(color: DSColors.black, fontSize: 16),
                ),
              ],
            ),
          ),
          Container(
            height: 80,
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_E5)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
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
                          data: "210618159919",
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black9),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        DSTouchable(
                            onPress: () {
                              Clipboard.setData(
                                  const ClipboardData(text: "我是复制内容"));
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
                                    color: DSColors.black9, fontSize: 14),
                              ),
                            ))
                      ],
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "购买时间：",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                    DSText(
                      data: "2021年06月18日 15:00:00",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSText(
                  data: "支付方式：",
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                ),
                DSText(
                  data: "微信支付",
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 获取操作
  Widget getAction() {
    return Container(
      color: DSColors.white,
      padding: EdgeInsets.symmetric(horizontal: 12),
      height: 50,
      child: Row(
        children: [
          Expanded(child: Container()),
          Expanded(
              child: Row(
            children: [
              Expanded(
                  child: DSTouchable(
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                    border: Border.all(color: DSColors.black3),
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                  ),
                  child: Center(
                    child: DSText(
                      data: "删除订单",
                      style: TextStyle(fontSize: 12, color: DSColors.black3),
                    ),
                  ),
                ),
              )),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                  child: DSTouchable(
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                    border: Border.all(color: DSColors.black3),
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                  ),
                  child: Center(
                    child: DSText(
                      data: "联系卖家",
                      style: TextStyle(fontSize: 12, color: DSColors.black3),
                    ),
                  ),
                ),
              )),
            ],
          )),
        ],
      ),
    );
  }
}
