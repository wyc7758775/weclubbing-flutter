import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'business_card_product_item.dart';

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

  @override
  void dispose() {
    super.dispose();
    // _cardDetailController.productSListController.dispose();
  }

  ///
  Widget _buildBody(BuildContext context) {
    return DSList<GetCardMallGoodsListResponseDataList>.sliver(
      listType: DSListType.waterfallFlowView,
      primary: true,
      listController: _cardDetailController.productSListController,
      refreshable: false,
      padding: EdgeInsets.symmetric(
        horizontal: Get.context!.wbSize.s12,
        vertical: Get.context!.wbSize.s12,
      ),
      requestNetworkData: (int index) async =>
          _cardDetailController.getProduct(index),
      waterfallFlowCrossAxisCount: 2,
      waterfallFlowMainAxisSpacing: 10,
      firstRefresh: true,
      frameRenderingPlaceholderBuilder: _placeholderBuilder,
      itemBuilder: _itemBuilder,
      sliversBuilder: (context, list) => [
        SliverPinnedToBoxAdapter(
          child: _header(),
        ),
        list
      ],
    );
  }

  Widget _header() {
    return Obx(() => Container(
          padding: EdgeInsets.only(bottom: Get.context!.wbSize.s12),
          child: DSSearch(
            placeholder: "输入搜索商品",
            value: _cardDetailController.keyword,
            showClear: true,
            onChange: (value) {
              _cardDetailController.keyword = value;
              DebounceHelper.debounce(
                'search keyword',
                () => _cardDetailController.productSListController
                    .silentRefresh(),
                wait: const Duration(seconds: 1),
              );
            },
          ),
        ));
  }

  Widget _placeholderBuilder(dynamic item, int index) {
    return Container(
      color: Colors.grey,
      height: 100,
    );
  }

  Widget _itemBuilder(GetCardMallGoodsListResponseDataList item, int index) {
    return BusinessCardProductItem(
      productItem: item,
    );
  }

  @override
  bool get wantKeepAlive => true;
}
