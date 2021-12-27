import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';

/// 海报商品选择
@GetXRouteGetPage(
    name: SharePageKeys.merchantPostGoodsPicker, binding: CompanyBinding)
class GoodsPicker extends StatefulWidget {
  ///
  const GoodsPicker({Key? key}) : super(key: key);

  @override
  _GoodsPickerState createState() => _GoodsPickerState();
}

class _GoodsPickerState extends State<GoodsPicker> {
  final String? merchantCode = Get.parameters["merchantCode"];
  final String? clerkId = Get.parameters["clerkId"];

  final controller = Get.find<CompanyController>();

  final max = 8;

  final List<String> eventCodes = <String>[].obs;

  final merchantListController = DSListController<HomeProductModel>();

  final cardShopListController =
      DSListController<GetCardMallGoodsListResponseDataList>();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "选择海报商品",
      action: [
        DSTouchable(onPress: () {
          Get.back<dynamic>(result: eventCodes);
        }, child: Obx(() {
          return Text(
            "确定(${eventCodes.length}/$max)",
            style: TextStyle(color: DSColors.primaryColor, fontSize: 12),
          );
        })),
      ],
      body: Container(
        padding: const EdgeInsets.all(12),
        child:
            (clerkId ?? "").isEmpty ? getMerchantGoods() : getCardShopGoods(),
      ),
    );
  }

  Widget getMerchantGoods() {
    return DSList<HomeProductModel>.waterfallFlow(
        listController: merchantListController,
        waterfallFlowCrossAxisCount: 2,
        waterfallFlowMainAxisSpacing: 10,
        waterfallFlowCrossAxisSpacing: 10,
        requestNetworkData: (int page) async {
          final result = await controller.getMerchantShareGoods(
              storeCode: merchantCode ?? "", index: page);
          return DSListRequestNetworkResult<HomeProductModel>(
            noMore: (result.page ?? 1) <= page,
            data: result.xList ?? [],
          );
        },
        itemBuilder: (HomeProductModel item, int index) {
          final name = item.title ?? "";
          final price =
              Util.getPriceInFen2yuan((item.minPrice ?? 0).toString());
          final image = Commons.getGoodsPoster(item.fileJson);
          final typeCode = item.typeCode ?? "";
          final productCode = item.product?.typeCode ?? "";
          final addressCode = item.addressType ?? "";
          final count = 0;
          final isChoose = item.isChoose ?? false;
          return DSTouchable(
              onPress: () {
                item.isChoose = !item.isChoose!;
                if (item.isChoose!) {
                  eventCodes.add(item.code ?? "");
                } else {
                  eventCodes.remove(item.code ?? "");
                }
                merchantListController.updateAt(index, item);
              },
              child: getItem(name, image, price, typeCode, productCode,
                  addressCode, count, isChoose));
        });
  }

  Widget getCardShopGoods() {
    return DSList<GetCardMallGoodsListResponseDataList>.waterfallFlow(
        listController: cardShopListController,
        waterfallFlowCrossAxisCount: 2,
        waterfallFlowMainAxisSpacing: 10,
        waterfallFlowCrossAxisSpacing: 10,
        requestNetworkData: (int page) async {
          final result = await controller.getCardShopShareGoods(
              storeCode: merchantCode ?? "", index: page);
          return DSListRequestNetworkResult<
              GetCardMallGoodsListResponseDataList>(
            noMore: (result.page ?? 1) <= page,
            data: result.xList ?? [],
          );
        },
        itemBuilder: (GetCardMallGoodsListResponseDataList item, int index) {
          final name = item.title ?? "";
          final price =
              Util.getPriceInFen2yuan((item.minPrice ?? 0).toString());
          final image = Commons.getGoodsPoster(item.fileJson);
          final typeCode = item.typeCode ?? "";
          final productCode = item.product?.typeCode ?? "";
          final addressCode = item.addressType ?? "";
          final count = 0;
          final isChoose = item.isChoose ?? false;
          return DSTouchable(
              onPress: () {
                item.isChoose = !item.isChoose!;
                if (item.isChoose!) {
                  eventCodes.add(item.code ?? "");
                } else {
                  eventCodes.remove(item.code ?? "");
                }
                cardShopListController.updateAt(index, item);
              },
              child: getItem(name, image, price, typeCode, productCode,
                  addressCode, count, isChoose));
        });
  }

  Widget getItem(
    String goodsName,
    String image,
    String price,
    String typeCode,
    String productCode,
    String addressType,
    int count,
    bool isChoose,
  ) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: DSColors.white,
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: DSImage.network(
                  image,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                            child: Text(
                          goodsName,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 14),
                        ))
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "￥",
                          style: TextStyle(
                              color: DSColors.color_FF6300, fontSize: 10),
                        ),
                        Text(
                          price,
                          style: TextStyle(
                              color: DSColors.color_FF6300, fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        TagTypeGoods(
                          addressType: addressType,
                          goodsPay: productCode,
                          typeCode: typeCode,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.people_outline,
                          size: 15,
                          color: DSColors.black6,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          count.toString(),
                          style:
                              TextStyle(color: DSColors.black6, fontSize: 10),
                        ),
                        Expanded(child: Container()),
                        DSIcon(
                          icon: Iconfont.iconShareBack,
                          size: 25,
                          color: DSColors.white,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          "分享",
                          style:
                              TextStyle(color: DSColors.black6, fontSize: 10),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
          if (isChoose)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: DSColors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        size: 50,
                        color: DSColors.white,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "已选择",
                        style: TextStyle(color: DSColors.white, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
            )
        ],
      ),
    );
  }
}
