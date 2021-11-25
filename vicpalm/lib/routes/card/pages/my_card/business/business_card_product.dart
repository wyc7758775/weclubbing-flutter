import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/business_card_product_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 商品列表
class BusinessCardProduct extends StatefulWidget {
  ///
  const BusinessCardProduct({Key? key}) : super(key: key);

  @override
  State<BusinessCardProduct> createState() => _BusinessCardProductState();
}

class _BusinessCardProductState extends State<BusinessCardProduct>
    with AutomaticKeepAliveClientMixin {
  /// 控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  @override
  Widget build(BuildContext context) {
    return _buildBody(context);
  }

  ///
  Future<DSListRequestNetworkResult<int>> test(int index) async {
    return DSListRequestNetworkResult<int>(data: [1, 2, 3, 4, 5], noMore: true);
  }

  ///
  Widget _buildBody(BuildContext context) {
    return Container(
      color: Colors.white,
      child: DSList<GetCardMallGoodsListResponseDataList>.waterfallFlow(
        primary: true,
        refreshable: false,
        // header: _header(),
        padding: EdgeInsets.symmetric(
          horizontal: Get.context!.wbSize.s12,
          vertical: Get.context!.wbSize.s12,
        ),
        requestNetworkData: (int index) async =>
            _cardDetailController.getProduct(index),
        waterfallFlowCrossAxisCount: 2,
        waterfallFlowMainAxisSpacing: 10,
        waterfallFlowCrossAxisSpacing: 10,
        firstRefresh: true,
        frameRenderingPlaceholderBuilder: _placeholderBuilder,
        itemBuilder: _itemBuilder,
      ),
    );
  }

  Widget _header() {
    return Container(width: 353, height: 80, color: Colors.red);
  }

  Widget _placeholderBuilder(dynamic item, int index) {
    return const SizedBox();
  }

  Widget _itemBuilder(GetCardMallGoodsListResponseDataList item, int index) {
    return BusinessCardProductItem(
      productItem: item,
    );
  }

  @override
  bool get wantKeepAlive => true;
}
