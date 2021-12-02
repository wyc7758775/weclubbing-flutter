import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/company_news_item.dart';
import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'business_card_news_header.dart';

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
    return DSList<CompanyNewsList>.sliver(
      listType: DSListType.listView,
      primary: true,
      refreshable: false,
      listController: _businessCardController.newDSListController,
      padding: EdgeInsets.symmetric(
        horizontal: Get.context!.wbSize.s12,
        vertical: Get.context!.wbSize.s12,
      ),
      requestNetworkData: (int index) async =>
          _cardDetailController.getNewsListApi(index),
      firstRefresh: true,
      frameRendering: true,
      frameRenderingPlaceholderBuilder: _placeholderBuilder,
      itemBuilder: _itemBuilder,
      sliversBuilder: (context, list) => [
        SliverToBoxAdapter(
          child: BusinessCardNewsHeader(
            cardDetails: _cardDetailController.cardDetails,
          ),
        ),
        SliverPinnedToBoxAdapter(
          child: _pinnedHeader(),
        ),
        list,
      ],
    );
  }

  Widget _pinnedHeader() {
    return Obx(() {
      final tempArray = <Widget>[];
      for (var i in _cardDetailController.newsTypeList) {
        tempArray.add(DSButton(
          text: i.typeName,
        ));
      }

      return DSLoader(
        request: () async {
          await _cardDetailController.getNewsTypeList();
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) => Container(
          height: 60,
          color: context.color_f8f8f8,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: tempArray,
            ),
          ),
        ),
      );
    });
  }

  Widget _placeholderBuilder(dynamic item, int index) {
    return const SizedBox();
  }

  Widget _itemBuilder(dynamic item, int index) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Get.context!.wbSize.s12),
      child: Obx(() => CompanyNewsItem(
            dataList: _cardDetailController.newsList,
            index: index,
            footerType: _cardDetailController.isMindStore
                ? FooterType.clerk
                : FooterType.merchant,
            handleCancelShow: (int index) {
              String? newsId = _cardDetailController.newsList[index].id;
              _businessCardController.handleNoShowNewsInClerk(newsId);
            },
            handleTopNews: (int index) {
              String? newsId = _cardDetailController.newsList[index].id;
              _businessCardController.handleTopNewsInClerk(newsId);
            },
          )),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
