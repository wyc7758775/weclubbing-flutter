import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_source_details_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_source_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_source_header.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

@GetXRouteGetPage(
    name: GoodsPageKeys.goodsSourceDetails, binding: GoodsSourceDetailsBinding)

/// 货源详情
// ignore: must_be_immutable
class GoodsSourceDetails extends GetView<GoodsSourceDetailsController> {
  /// 商品code
  String? goodsCode;

  /// 上下文
  late BuildContext mContext;

  /// 商品实体

  ///
  GoodsSourceDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (goodsCode == null) {
      mContext = context;
      goodsCode = Get.parameters["code"].toString();
      getData();
    }

    return PageWidget(
      showAppBar: false,
      backgroundColor: DSColors.color_F8,
      body: Column(
        children: [
          Expanded(
            child: EasyRefresh(
              onLoad: getData,
              onRefresh: refresh,
              child: CustomScrollView(
                slivers: [
                  SliverPersistentHeader(
                    delegate: GoodsSourceHeader(
                      minHeight: 50,
                      maxHeight: 350,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: getGoodsMessage(),
                  ),
                  SliverToBoxAdapter(
                    child: getSourceData(),
                  ),
                  SliverToBoxAdapter(
                    child: getSourceSkus(),
                  ),
                  SliverToBoxAdapter(
                    child: getIntroduce(),
                  ),
                ],
              ),
            ),
          ),
          getAction(),
        ],
      ),
    );
  }

  /// 刷新
  Future<bool> refresh() async {
    await getData();

    return true;
  }

  /// 读取数据
  Future<void> getData() async {
    controller.getGoodsSourceDetailsByCode(goodsCode!);
  }

  /// 商品信息
  Widget getGoodsMessage() {
    String price = "65.00";
    String advincePrice = "建议零售价￥130.00";
    String profit = "预计收益+52%";
    String title = "广西特产淮山薏米米糕/450克10包/包邮/颜色随机";
    String stock = "已有1人代理，库存剩余100";
    String returnType = "支持退货";
    String logice = "物流商品";
    return Container(
      color: DSColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 45,
            child: Row(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    DSText(
                      data: "￥",
                      style:
                          TextStyle(fontSize: 12, color: DSColors.color_FF6300),
                    ),
                    const SizedBox(
                      width: 3,
                    ),
                    DSText(
                      data: price,
                      style:
                          TextStyle(fontSize: 16, color: DSColors.color_FF6300),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 10,
                ),
                DSText(
                  data: advincePrice,
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                ),
              ],
            ),
          ),
          DSText(
            data: profit,
            style: TextStyle(fontSize: 12, color: DSColors.black9),
          ),
          const SizedBox(
            height: 12,
          ),
          DSText(
            data: title,
            style: TextStyle(fontSize: 14, color: DSColors.black6),
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: DSColors.black9,
                    size: 12,
                  ),
                  const SizedBox(
                    width: 3,
                  ),
                  DSText(
                    data: logice,
                    style: TextStyle(fontSize: 12, color: DSColors.black9),
                  ),
                ],
              ),
              DSText(
                data: stock,
                style: TextStyle(fontSize: 12, color: DSColors.black9),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(top: 6, bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              color: DSColors.color_F8,
            ),
            child: DSText(
              data: returnType,
              style: TextStyle(fontSize: 12, color: DSColors.black9),
            ),
          )
        ],
      ),
    );
  }

  /// 货源数据
  Widget getSourceData() {
    return Container(
      padding: const EdgeInsets.all(12),
      color: DSColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DSText(
            data: "货源数据",
            style: TextStyle(
                fontSize: 16,
                color: DSColors.black,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSText(
                    data: "近30天销量",
                    style: TextStyle(color: DSColors.black6, fontSize: 12),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      DSText(
                        data: "0",
                        style: TextStyle(
                            fontSize: 18,
                            color: DSColors.black,
                            fontWeight: FontWeight.bold),
                      ),
                      DSText(
                        data: "份",
                        style: TextStyle(fontSize: 12, color: DSColors.black3),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSText(
                    data: "发货时长",
                    style: TextStyle(color: DSColors.black6, fontSize: 12),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      DSText(
                        data: "0",
                        style: TextStyle(
                            fontSize: 18,
                            color: DSColors.black,
                            fontWeight: FontWeight.bold),
                      ),
                      DSText(
                        data: "天",
                        style: TextStyle(fontSize: 12, color: DSColors.black3),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  DSText(
                    data: "平均0天到货",
                    style: TextStyle(color: DSColors.black9, fontSize: 10),
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSText(
                    data: "近30天代理",
                    style: TextStyle(color: DSColors.black6, fontSize: 12),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      DSText(
                        data: "1",
                        style: TextStyle(
                            fontSize: 18,
                            color: DSColors.black,
                            fontWeight: FontWeight.bold),
                      ),
                      DSText(
                        data: "人",
                        style: TextStyle(fontSize: 12, color: DSColors.black3),
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  /// 货源规格
  Widget getSourceSkus() {
    return DSTouchable(
      onPress: () {},
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: DSColors.color_F8)),
          color: DSColors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            DSText(
              data: "货源规格",
              style: TextStyle(
                  color: DSColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
            Icon(
              Icons.keyboard_arrow_right,
              size: 20,
              color: DSColors.color_E5,
            ),
          ],
        ),
      ),
    );
  }

  /// 商品介绍
  Widget getIntroduce() {
    return Container(
      padding: const EdgeInsets.all(12),
      color: DSColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DSText(
            data: "图文详情",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: DSColors.black),
          ),
          const SizedBox(
            height: 10,
          ),
          DSText(
            data: "goods.description",
            style: TextStyle(fontSize: 14, color: DSColors.black3),
          ),
        ],
      ),
    );
  }

  /// 操作
  Widget getAction() {
    return Container(
      height: 50 + MediaQuery.of(mContext).padding.bottom,
      padding: EdgeInsets.only(
          left: 12, right: 12, bottom: MediaQuery.of(mContext).padding.bottom),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              DSTouchable(
                onPress: () {
                  toCompany();
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DSIcon(
                      icon: Iconfont.iconCompany,
                      color: DSColors.black9,
                    ),
                    DSText(
                      data: "企业主页",
                      style: TextStyle(fontSize: 8, color: DSColors.black9),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 30,
              ),
              DSTouchable(
                onPress: () {
                  toIm();
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DSIcon(
                      icon: Iconfont.iconContact,
                      color: DSColors.black9,
                    ),
                    DSText(
                      data: "聊天",
                      style: TextStyle(fontSize: 8, color: DSColors.black9),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            children: [
              DSTouchable(
                onPress: () {
                  showTips(isAll: true);
                },
                child: Container(
                  height: 30,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(20),
                    ),
                  ),
                  child: Center(
                    child: DSText(
                      data: "货源代理",
                      style: TextStyle(
                        fontSize: 14,
                        color: DSColors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 12,
              ),
              DSTouchable(
                onPress: () {
                  showTips(isAll: true);
                },
                child: Container(
                  height: 30,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(20),
                    ),
                  ),
                  child: Center(
                    child: DSText(
                      data: "整店货源代理",
                      style: TextStyle(
                        fontSize: 14,
                        color: DSColors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  /// 跳转企业
  void toCompany() {
    Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage);
  }

  /// 跳转IM
  void toIm() {}

  /// 提示
  void showTips({bool isAll = false}) {
    DSDialog.show(
        titleText: "提示",
        messageText: isAll ? "是否申请代理此货源" : "是否一键申请代理此店货源",
        onConfirm: () {
          if (isAll) {
            sourceDelegateAll();
          } else {
            sourceDelegate();
          }
        });
  }

  /// 货源代理
  void sourceDelegate() {}

  /// 整店货源代理
  void sourceDelegateAll() {}
}
