import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_goods_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';

@GetXRouteGetPage(
    name: CompanyPageKeys.merchantGoodsList, binding: CompanyBinding)

/// 房地产的商品列表
class MerchantGoodsList extends StatefulWidget {
  ///
  const MerchantGoodsList({Key? key}) : super(key: key);

  @override
  _MerchantGoodsListState createState() => _MerchantGoodsListState();
}

class _MerchantGoodsListState extends State<MerchantGoodsList> {
  final controller = Get.find<CompanyController>();

  final merchantCode = Get.arguments.toString();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "商品列表",
        body: Container(
          padding: const EdgeInsets.all(12),
          child: DSList<CompanyGoodsList>.waterfallFlow(
              refreshable: false,
              waterfallFlowCrossAxisCount: 2,
              waterfallFlowMainAxisSpacing: 10,
              waterfallFlowCrossAxisSpacing: 10,
              primary: true,
              requestNetworkData: (page) async {
                final result = await controller.getMerchantGoodsList(
                    merchantCode: merchantCode, page: page);

                return DSListRequestNetworkResult(
                  noMore: result.page >= page,
                  data: result.xList,
                );
              },
              itemBuilder: (CompanyGoodsList _goods, int index) {
                final _company = _goods.merchant;
                final image =
                    Commons.getGoodsPoster(_goods.fileJson.toString());
                return DSTouchable(
                  onPress: () {
                    Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                        parameters: {"code": _goods.code});
                  },
                  child: VideoGoodsView(
                    // id: _goods.id,
                    companyName: _company.name,
                    goodsName: _goods.title,
                    companyImage: _company.bgUrls[0],
                    price: _goods.minPriceYuan,
                    goodsImage: image,
                    goodsProductType: _goods.product.typeCode,
                    logistics: _goods.addressType,
                    typeCode: _goods.typeCode,
                  ),
                );
              }),
        ));
  }
}
