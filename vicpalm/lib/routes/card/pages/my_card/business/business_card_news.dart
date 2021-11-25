import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/company_news_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 动态列表
class BusinessCardNews extends StatefulWidget {
  ///
  const BusinessCardNews({Key? key}) : super(key: key);

  @override
  State<BusinessCardNews> createState() => _BusinessCardNewsState();
}

class _BusinessCardNewsState extends State<BusinessCardNews>
    with AutomaticKeepAliveClientMixin {
  /// 控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  /// 商务名片 控制器
  final _businessCardController = Get.find<BusinessCardController>();

  @override
  Widget build(BuildContext context) => _buildBody(context);

  ///
  Widget _buildBody(BuildContext context) {
    return DSList<CompanyNewsList>.list(
      listController: _businessCardController.newDSListController,
      primary: true,
      refreshable: false,
      padding: EdgeInsets.symmetric(
        horizontal: Get.context!.wbSize.s12,
        vertical: Get.context!.wbSize.s12,
      ),
      requestNetworkData: (int index) async =>
          _cardDetailController.getNewsListApi(index),
      firstRefresh: true,
      // frameRendering: true,
      frameRenderingPlaceholderBuilder: _placeholderBuilder,
      itemBuilder: _itemBuilder,
    );
  }

  Widget _placeholderBuilder(dynamic item, int index) {
    return const SizedBox();
  }

  Widget _itemBuilder(dynamic item, int index) {
    return CompanyNewsItem(
      dataList: _cardDetailController.newsList,
      index: index,
      footerType: FooterType.clerk,
      handleCancelShow: (int index) {
        String? newsId = _cardDetailController.newsList[index].id;
        _businessCardController.handleNoShowNewsInClerk(newsId);
      },
      handleTopNews: (int index) {
        String? newsId = _cardDetailController.newsList[index].id;
        _businessCardController.handleTopNewsInClerk(newsId);
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}
