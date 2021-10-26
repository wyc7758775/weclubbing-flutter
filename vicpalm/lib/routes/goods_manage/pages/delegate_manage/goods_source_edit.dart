import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/delegate_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/delegate_manage_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/proxy_record.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/delegate_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';

/// 货源待编辑
@GetXRouteGetPage(
    name: GoodsManagePageKeys.goodsSourceEdit, binding: DelegateManageBinding)
class GoodsSourceEdit extends StatefulWidget {
  ///
  const GoodsSourceEdit({Key? key}) : super(key: key);

  @override
  _GoodsSourceEditState createState() => _GoodsSourceEditState();
}

class _GoodsSourceEditState extends State<GoodsSourceEdit> {
  final controller = Get.find<DelegateManageController>();

  final dataList = <String>[].obs;

  int pageIndex = 0;

  final easyRefreshController = EasyRefreshController();

  String action = "";
  String code = "";

  @override
  void initState() {
    super.initState();
    if (Get.parameters["action"] != null) {
      action = Get.parameters["action"]!;
    }
    if (Get.parameters["code"] != null) {
      code = Get.parameters["code"]!;
    }
    refresh();
  }

  Future<bool> refresh() async {
    await getData(isRefresh: true);
    return true;
  }

  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      pageIndex = 1;
    } else {
      pageIndex++;
    }
    if (action == "supplier") {
      controller.getGoodsSourceList(
          pageIndex: pageIndex,
          storeCode: code,
          controller: easyRefreshController);
    } else {
      controller.getAgentDelegateList(
          pageIndex: pageIndex,
          agentCode: code,
          controller: easyRefreshController);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "货源待编辑",
        body: SafeArea(
          child: Obx(() {
            return EasyRefresh(
              onLoad: getData,
              onRefresh: refresh,
              child: ListView.builder(
                itemCount: action == "supplier"
                    ? controller.supplierDelegateRecord.length
                    : controller.agentDelegateRecord.length,
                itemBuilder: (BuildContext context, int index) {
                  final data = action == "supplier"
                      ? controller.supplierDelegateRecord[index]
                      : controller.agentDelegateRecord[index];
                  return getItem(index, data);
                },
              ),
            );
          }),
        ));
  }

  Widget getItem(int index, ProxyRecordList data) {
    final shopName = data.product?.store?.name ?? "";
    final merchantImage = data.product?.store?.userHeadimg ?? "";
    final city = data.product?.store?.merchantCity?.name ?? "";
    final image = Commons.getGoodsImg(data.product?.fileJson ?? "").isNotEmpty
        ? Commons.getGoodsImg(data.product?.fileJson ?? "")[0].toString()
        : "";
    final title = data.product?.name;
    int temp = 0;
    for (int i = 0; i < (data.product?.skus ?? []).length; i++) {
      if (data.product!.skus![i].price! < data.product!.skus![temp].price!) {
        temp = i;
      }
    }

    final price = (data.product?.skus ?? []).isNotEmpty
        ? data.product!.skus![temp].priceYuan
        : "";
    return Container(
      margin: const EdgeInsets.only(left: 14, right: 14, top: 14),
      padding: const EdgeInsets.only(left: 14, right: 14, top: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  merchantImage,
                  width: 20,
                  height: 20,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                  child: DSText(
                data: shopName,
                style: TextStyle(color: DSColors.black3, fontSize: 12),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )),
              const SizedBox(
                width: 5,
              ),
              Icon(
                Icons.location_on_outlined,
                size: 15,
                color: DSColors.black9,
              ),
              DSText(
                data: city,
                style: TextStyle(color: DSColors.black9, fontSize: 10),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      image,
                      width: 85,
                      height: 85,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: DSText(
                              data: title,
                              style: TextStyle(
                                  color: DSColors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: DSText(
                              data: "测试自动发货活动，价格翻翻",
                              style: TextStyle(
                                color: DSColors.black3,
                                fontSize: 12,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      DSText(
                        data: "渠道价格$price",
                        style: TextStyle(
                          color: DSColors.black3,
                          fontSize: 11,
                        ),
                      ),
                      DSText(
                        data: "品牌厂家通过申请",
                        style: TextStyle(
                          color: DSColors.color_ad4043,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ))
                ],
              ),
            ),
          ),
          if (action == "supplier")
            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_E5)),
              ),
              height: 55,
              child: Row(
                textDirection: TextDirection.rtl,
                children: [
                  DSTouchable(
                      onPress: () => quiltDelegate(index),
                      child: Container(
                        width: 75,
                        height: 30,
                        decoration: BoxDecoration(
                          border: Border.all(color: DSColors.black9),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: DSText(
                            data: "退出代理",
                            style:
                                TextStyle(color: DSColors.black9, fontSize: 11),
                          ),
                        ),
                      )),
                  const SizedBox(
                    width: 12,
                  ),
                  DSTouchable(
                      onPress: () => toEdit(index),
                      child: Container(
                        width: 75,
                        height: 30,
                        decoration: BoxDecoration(
                          border: Border.all(color: DSColors.primaryColor),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: DSText(
                            data: "开始编辑",
                            style: TextStyle(
                                color: DSColors.primaryColor, fontSize: 11),
                          ),
                        ),
                      )),
                ],
              ),
            )
        ],
      ),
    );
  }

  void quiltDelegate(int index) {}

  void toEdit(int index) {
    Get.toNamed<dynamic>(GoodsManagePageKeys.goodsSourceEditDetails);
  }
}
